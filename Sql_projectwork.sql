CREATE DATABASE Resume_Analyzer;
USE Resume_Analyzer;
CREATE TABLE jobs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(100),
  description TEXT,
  keywords TEXT  -- store comma-separated keywords
);
INSERT INTO jobs (title, description, keywords) VALUES
("Data Analyst", "Analyze data and create dashboards using SQL, Power BI, and Python.", "sql,python,power bi"),
("Python Developer", "Develop web applications using Python and Django framework.", "python,django,git"),
("Machine Learning Engineer", "Build ML models with Scikit-learn and Pandas.", "scikit-learn,pandas,machine learning"),
("Business Analyst", "Work with stakeholders and create reports using Excel and Tableau.", "excel,tableau,communication"),
("Frontend Developer", "Design and build user interfaces with HTML, CSS, and JavaScript.", "html,css,javascript"),
("Backend Developer", "Develop REST APIs using Flask and SQL databases.", "flask,sql,python"),
("Full Stack Developer", "Develop and maintain web applications using MERN stack.", "react,node,mongodb,express"),
("Cloud Engineer", "Deploy cloud-based applications on AWS and use CI/CD for automation.", "aws,docker,ci/cd"),
("Data Engineer", "Build and manage data pipelines with Spark, Python, and SQL.", "python,spark,sql"),
("AI Researcher", "Research NLP models using Huggingface and PyTorch.", "nlp,pytorch,transformers"),
("DevOps Engineer", "Automate builds and deployments using Jenkins and Docker.", "jenkins,docker,kubernetes"),
("Cybersecurity Analyst", "Monitor systems and implement security protocols.", "network security,firewall,siem"),
("Android Developer", "Build mobile apps using Kotlin and Android Studio.", "android,kotlin,xml"),
("iOS Developer", "Develop iOS apps using Swift and Xcode.", "swift,xcode,ios"),
("Product Manager", "Lead cross-functional teams and define product roadmaps.", "agile,leadership,roadmapping"),
("QA Engineer", "Test software manually and with automation tools like Selenium.", "testing,selenium,automation"),
("Technical Writer", "Write technical documents and user manuals.", "documentation,writing,api"),
("BI Developer", "Create dashboards and reports using Power BI and DAX.", "power bi,dax,data visualization"),
("Robotics Engineer", "Develop autonomous robots using ROS and C++.", "ros,c++,robotics"),
("Game Developer", "Develop games using Unity and C#.", "unity,c#,gamedev");
SELECT * FROM jobs;