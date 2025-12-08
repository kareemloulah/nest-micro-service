import os
import requests
from flask import Flask, redirect, render_template, request, session, flash
from flask_session import Session
from datetime import datetime

app = Flask(__name__)
app.secret_key = os.getenv('FLASK_SECRET_KEY', 'dev-secret-change-me')
app.config['SESSION_TYPE'] = 'filesystem'
Session(app)


# API Configuration (same pattern as API_POST_URL, API_GET_URL)
API_BASE = os.getenv('API_BASE', 'http://kong:8000')
PORT = int(os.getenv('PORT', 5000))


@app.route("/", methods=["GET"])
def index():
    """Redirect to login or posts"""
    if 'access_token' in session:
        return redirect('/posts')
    return redirect('/login')


@app.route("/login", methods=["GET", "POST"])
def login():
    """
    Render login page or authenticate user
    - GET: Shows the form
    - POST: Sends credentials to API and handles response
    """
    if request.method == "POST":
        data = {
            'email': request.form.get("email"),
            'password': request.form.get("password")
        }
        
        resp = requests.post(f"{API_BASE}/auth/v1/auth/login", json=data)

        if resp and resp.json().get('statusCode') == 201:
            data = resp.json()
            session['user'] = data.get('data').get('user')
            session['access_token'] = data.get('data').get('accessToken')
            flash('Login successful!', 'success')
            return redirect('/posts')
        else:
            error_msg = resp.json().get('error', 'Login failed') if resp else 'API unavailable'
            flash(f'Error: {error_msg}', 'danger')

    # preserves the real host From nginx (same pattern as yours)
    host = request.headers.get("Host")
    return render_template(
        "login.html",
        base_url=host,
        headers=session
    ), 200


@app.route("/signup", methods=["GET", "POST"])
def signup():
    """
    Render signup page or register new user
    """
    if request.method == "POST":
        data = {
            'email': request.form.get("email"),
            'password': request.form.get("password"),
            'firstName': request.form.get("firstName"),
            'lastName': request.form.get("lastName")
        }
        
        resp = requests.post(f"{API_BASE}/auth/v1/auth/signup",headers={"Content-Type": "application/json"}, json=data)

        if resp.status_code == 201:
            data = resp.json()
            session['user'] = data.get('data').get('user')
            session['access_token'] = data.get('data').get('accessToken')
            flash('Account created successfully!', 'success')
            return redirect('/posts')
        else:
            error_msg = resp.json().get('error', 'Signup failed') if resp else 'API unavailable'
            flash(f'Error: {error_msg,resp.json()}', 'danger')
    
    host = request.headers.get("Host")
    return render_template(
        "signup.html",
        base_url=host
    ), 200


@app.route("/logout")
def logout():
    """Clear session and redirect (simple pattern)"""
    session.clear()
    flash('Logged out successfully.', 'info')
    return redirect('/login')


@app.route("/posts", methods=["GET", "POST"])
def posts():
    """
    Show all posts for logged-in user
    """
    if "access_token" not in session:
        return redirect("/login")

    token = session.get("access_token")
    user = session.get("user")
    host = request.headers.get("Host")

    # Common headers
    headers = {
        "Authorization": f"Bearer {token}",
        "Content-Type": "application/json",
    }

    # Params from query string (works for both GET and POST)
    params = {
        "authorId": user.get("id"),
        "search": request.args.get("search", ""),
        "page": request.args.get("page", 1),
        "limit": request.args.get("limit", 10),
    }

    posts = []

    # Fetch posts on GET or POST
    try:
        resp = requests.get(f"{API_BASE}/post/v1/post", headers=headers, params=params)

        if resp.status_code == 200:
            data = resp.json()
            posts = data.get("data", {}).get("items", [])
        else:
            flash("Failed to load posts", "danger")
    except Exception as e:
        flash(f"Error fetching posts: {str(e)}", "danger")

    return render_template(
        "posts.html",
        posts=posts,
        user=user,
        base_url=host
    ), 200



@app.route("/posts/create", methods=["GET", "POST"])
def create_post():
    """
    Create new post 
    """
    if 'access_token' not in session:
        return redirect('/login')

    token = session.get("access_token")
    host = request.headers.get("Host")

    if request.method == "POST":
        headers = {
            "Authorization": f"Bearer {session.get("access_token")}",
            "Content-Type": "application/json"
        }

        data = {

            "title": request.form.get("title"), 
            "content": request.form.get("content"), 
            "images": [], # Placeholder for images
        }

        try:
            resp = requests.post(
                f"{API_BASE}/post/v1/post",
                json=data,
                headers=headers
            )

            if resp.status_code == 201:
                flash("Post created successfully!", "success")
                return redirect("/posts")
            else:
                error_msg = resp.json().get("error", "Failed to create post")
                flash(f"Error: {error_msg,resp.json()}", "danger")

        except Exception as e:
            flash(f"API Error: {str(e)}", "danger")

    return render_template(
        "create_post.html",
        base_url=host
    ), 200



@app.route("/health")
def health():
    """Health check endpoint"""
    return {
        'status': 'healthy',
        'session_active': bool(session.get('access_token'))
    }, 200


if __name__ == "__main__":
    print("🚀 BlogHub Client UI starting...")
    print(f"   Health: /health")
    print(f"   UI: http://localhost:{PORT}")
    
    app.run(host="0.0.0.0", port=PORT, debug=True)
