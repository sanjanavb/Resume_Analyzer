from flask import Flask, render_template, request
import fitz  # PyMuPDF
import mysql.connector

app = Flask(__name__)

# --------- MySQL Connection & Job Loader ---------


def load_jobs_from_mysql():
    connection = mysql.connector.connect(
        host="localhost",
        user="root",
        password="sanjanavb05",
        database="Resume_Analyzer"
    )
    cursor = connection.cursor(dictionary=True)
    cursor.execute("SELECT * FROM jobs")
    rows = cursor.fetchall()
    cursor.close()
    connection.close()

    job_list = []
    for row in rows:
        job_list.append({
            "title": row["title"],
            "description": row["description"],
            "keywords": [kw.strip().lower() for kw in row["keywords"].split(',')]
        })
    return job_list

# --------- PDF Text Extractor ---------


def extract_text_from_pdf(file):
    doc = fitz.open(stream=file.read(), filetype="pdf")
    text = ""
    for page in doc:
        text += page.get_text()
    return text.lower()

# --------- Matching Logic ---------


def match_jobs_simple(resume_text, jobs):
    matched = []
    for job in jobs:
        keywords = job['keywords']
        matched_keywords = [word for word in keywords if word in resume_text]
        match_score = int((len(matched_keywords) / len(keywords)) * 100)

        if matched_keywords:
            matched.append({
                "title": job['title'],
                "description": job['description'],
                "matched_keywords": matched_keywords,
                "score": match_score
            })
    return matched

# --------- Flask Routes ---------


@app.route("/", methods=["GET", "POST"])
def index():
    if request.method == "POST":
        if "resume" not in request.files:
            return "No file uploaded", 400
        file = request.files["resume"]
        if file.filename == "":
            return "No file selected", 400
        resume_text = extract_text_from_pdf(file)

        jobs = load_jobs_from_mysql()
        matched_jobs = match_jobs_simple(resume_text, jobs)

        return render_template("result.html", matches=matched_jobs)

    return render_template("index.html")


# --------- Run App ---------
if __name__ == "__main__":
    app.run(debug=True)
