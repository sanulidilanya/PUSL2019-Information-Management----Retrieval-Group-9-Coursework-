USE AIFreelancerPlatform;
INSERT INTO dbo.AICategory (category_name, category_type, description)
VALUES
    (N'Machine Learning',            N'Both', N'Supervised, unsupervised, and predictive modeling systems'),
    (N'Natural Language Processing', N'Both', N'Text classification, chatbots, summarization, and language models'),
    (N'Computer Vision',             N'Both', N'Image recognition, object detection, and visual inspection'),
    (N'Generative AI',               N'Both', N'LLM agents, RAG pipelines, diffusion media, and fine-tuning'),
    (N'Data Analytics',              N'Both', N'Business intelligence, forecasting, and statistical insights');
INSERT INTO dbo.UserAccount (email, password_hash, f_name, l_name, phone_number, created_at)
VALUES
    (N'kasun.perera@aihub.lk',    N'hash_kasun_01',    N'Kasun',    N'Perera',      N'+94771234501', N'2026-09-01'),
    (N'naduni.silva@aihub.lk',    N'hash_naduni_02',   N'Naduni',   N'Silva',       N'+94771234502', N'2026-09-02'),
    (N'tharindu.jay@aihub.lk',    N'hash_tharindu_03', N'Tharindu', N'Jayasinghe',  N'+94771234503', N'2026-09-03'),
    (N'amaya.fernando@aihub.lk',  N'hash_amaya_04',    N'Amaya',    N'Fernando',    N'+94771234504', N'2026-09-04'),
    (N'dilshan.r@aihub.lk',       N'hash_dilshan_05',  N'Dilshan',  N'Ratnayake',   N'+94771234505', N'2026-09-05'),
    (N'ishara.m@aihub.lk',        N'hash_ishara_06',   N'Ishara',   N'Mendis',      N'+94771234506', N'2026-09-06'),
    (N'ravindu.sen@aihub.lk',     N'hash_ravindu_07',  N'Ravindu',  N'Senanayake',  N'+94771234507', N'2026-09-07'),
    (N'chathuri.w@aihub.lk',      N'hash_chathuri_08', N'Chathuri', N'Wickrama',    N'+94771234508', N'2026-09-08'),
    (N'malith.d@aihub.lk',        N'hash_malith_09',   N'Malith',   N'Dias',        N'+94771234509', N'2026-09-09'),
    (N'sachini.g@aihub.lk',       N'hash_sachini_10',  N'Sachini',  N'Gunasekara',  N'+94771234510', N'2026-09-10'),
    (N'ops@lankafintech.lk',      N'hash_client_11',   N'Roshan',   N'De Silva',    N'+94712345611', N'2026-09-11'),
    (N'tech@ceylonretail.lk',     N'hash_client_12',   N'Anjali',   N'Kumar',       N'+94712345612', N'2026-09-12'),
    (N'healthtech@medpulse.lk',   N'hash_client_13',   N'Dinesh',   N'Abeywick',    N'+94712345613', N'2026-09-13'),
    (N'logistics@cargoflow.lk',   N'hash_client_14',   N'Nimali',   N'Kariyawasam', N'+94712345614', N'2026-09-14'),
    (N'edusmart@campuscloud.lk',  N'hash_client_15',   N'Nuwan',    N'Gunawardena', N'+94712345615', N'2026-09-15'),
    (N'agritech@greenharvest.lk', N'hash_client_16',   N'Thilina',  N'Bandara',     N'+94712345616', N'2026-09-16'),
    (N'travel@islandstays.lk',    N'hash_client_17',   N'Sanduni',  N'Rajapaksha',  N'+94712345617', N'2026-09-17'),
    (N'media@pulsewave.lk',       N'hash_client_18',   N'Kavinda',  N'Peiris',      N'+94712345618', N'2026-09-18'),
    (N'energy@gridsmart.lk',      N'hash_client_19',   N'Hasini',   N'Wijesinghe',  N'+94712345619', N'2026-09-19'),
    (N'shop@urbanmart.lk',        N'hash_client_20',   N'Shehan',   N'Alwis',       N'+94712345620', N'2026-09-20');
INSERT INTO dbo.Freelancer (
    freelancer_id, display_name, professional_title, biography,
    hourly_rate, portfolio_url, availability_status
)
VALUES
    (1,  N'Kasun AI Labs',     N'Machine Learning Engineer',       N'Builds predictive models, fraud detectors, and ML pipelines in Python.',    45.00, N'https://portfolio.example.com/kasun-ml',     N'Available'),
    (2,  N'Naduni NLP Studio', N'NLP & LLM Specialist',            N'Develops domain chatbots, semantic search, and RAG workflows.',            50.00, N'https://portfolio.example.com/naduni-nlp',   N'Available'),
    (3,  N'Tharindu Vision',   N'Computer Vision Engineer',        N'Specializes in object detection, OCR, and quality inspection systems.',   55.00, N'https://portfolio.example.com/tharindu-cv',  N'Busy'),
    (4,  N'Amaya GenAI',       N'Generative AI Architect',         N'Designs prompt pipelines, fine-tuned models, and AI assistants.',         60.00, N'https://portfolio.example.com/amaya-genai',  N'Available'),
    (5,  N'Dilshan Analytics', N'Data Scientist & BI Analyst',     N'Turns raw operational data into forecasting models and KPI dashboards.',   40.00, N'https://portfolio.example.com/dilshan-da',   N'Available'),
    (6,  N'Ishara DeepTech',   N'Deep Learning Researcher',        N'Trains neural networks for time-series and multimodal recognition.',       52.00, N'https://portfolio.example.com/ishara-dl',    N'Available'),
    (7,  N'Ravindu MLOps',     N'Applied ML & Deployment Dev',     N'Packages, monitors, and optimizes machine learning inference services.',  48.00, N'https://portfolio.example.com/ravindu-ml',   N'Busy'),
    (8,  N'Chathuri TextAI',   N'NLP & Document Automation Dev',   N'Automates contract parsing, ticket routing, and sentiment analysis.',     42.00, N'https://portfolio.example.com/chathuri-nlp', N'Available'),
    (9,  N'Malith VisualAI',   N'Computer Vision & Edge AI Dev',   N'Builds real-time camera analytics and retail shelf monitoring tools.',     47.00, N'https://portfolio.example.com/malith-cv',    N'Available'),
    (10, N'Sachini Insights',  N'Predictive Analytics Consultant', N'Delivers churn prediction, pricing models, and executive reporting.',     44.00, N'https://portfolio.example.com/sachini-da',   N'Available');
INSERT INTO dbo.Client (client_id, client_type, organization_name, website_url)
VALUES
    (11, N'Organization', N'Lanka FinTech Solutions', N'https://lankafintech.lk'),
    (12, N'Organization', N'Ceylon Retail Group',     N'https://ceylonretail.lk'),
    (13, N'Organization', N'MedPulse Health Systems', N'https://medpulse.lk'),
    (14, N'Organization', N'CargoFlow Logistics',     N'https://cargoflow.lk'),
    (15, N'Organization', N'CampusCloud EdTech',      N'https://campuscloud.lk'),
    (16, N'Organization', N'GreenHarvest AgriTech',   N'https://greenharvest.lk'),
    (17, N'Individual',   NULL,                      NULL),
    (18, N'Organization', N'PulseWave Digital Media', N'https://pulsewave.lk'),
    (19, N'Organization', N'GridSmart Energy',        N'https://gridsmart.lk'),
    (20, N'Organization', N'UrbanMart Commerce',      N'https://urbanmart.lk');
INSERT INTO dbo.AISkill (category_id, skill_name, description)
VALUES
    (1, N'Scikit-Learn & XGBoost',       N'Tabular classification, regression, and gradient boosting models'),
    (1, N'Time-Series Forecasting',      N'Demand forecasting and anomaly detection across sequential data'),
    (2, N'Transformer NLP & BERT',       N'Intent recognition, text classification, and named entity extraction'),
    (2, N'Information Retrieval & RAG',  N'Vector embeddings, semantic search, and grounded document QA'),
    (3, N'YOLO Object Detection',        N'Real-time object detection and bounding-box tracking in images/video'),
    (3, N'Optical Character Recognition',  N'Extracting structured text from invoices, receipts, and scanned forms'),
    (4, N'LLM Prompt & Agent Design',    N'Tool-using AI agents, structured outputs, and workflow orchestration'),
    (4, N'LoRA & Model Fine-Tuning',     N'Adapting open-weight models for domain-specific tasks'),
    (5, N'Predictive Churn Modeling',    N'Customer retention scoring and cohort behavior analysis'),
    (5, N'SQL & BI Data Modeling',       N'Analytical querying, metric definitions, and dashboard pipelines');

INSERT INTO dbo.AIService (category_id, service_name, description)
VALUES
    (1, N'Custom ML Predictive Model',        N'End-to-end training, validation, and delivery of predictive ML models'),
    (1, N'Fraud & Risk Scoring Pipeline',     N'Automated risk scoring model for transactions and user onboarding'),
    (2, N'Customer Support AI Chatbot',       N'Conversational assistant trained on FAQs, policies, and help docs'),
    (2, N'Automated Document Summarizer',     N'Extracts key clauses, summaries, and action items from long documents'),
    (3, N'Visual Quality Inspection',         N'Automated defect detection on product images or camera feeds'),
    (3, N'Receipt & Invoice OCR Extractor',   N'Converts scanned receipts and forms into structured records'),
    (4, N'Enterprise RAG Knowledge Bot',      N'Question-answering assistant grounded in internal company files'),
    (4, N'AI Content & Workflow Assistant',   N'Custom generative workflows for drafting, tagging, and triage'),
    (5, N'Sales & Demand Forecasting Pack',   N'Forecasting models and visual reports for inventory and revenue'),
    (5, N'Customer Analytics & Segmentation', N'Behavioral segmentation and actionable retention recommendations');
INSERT INTO dbo.FreelancerSkill (freelancer_id, skill_id, proficiency_level, years_experience)
VALUES
    (1,  1, N'Expert',       4),
    (1,  2, N'Advanced',     3),
    (2,  3, N'Expert',       4),
    (2,  4, N'Expert',       3),
    (3,  5, N'Expert',       5),
    (3,  6, N'Advanced',     3),
    (4,  7, N'Expert',       3),
    (4,  8, N'Advanced',     2),
    (5,  9, N'Expert',       4),
    (5, 10, N'Expert',       5),
    (6,  2, N'Advanced',     3),
    (7,  1, N'Advanced',     3),
    (8,  3, N'Intermediate', 2),
    (9,  5, N'Advanced',     3),
    (10, 9, N'Advanced',     4);
INSERT INTO dbo.FreelancerService (freelancer_id, service_id, base_rate)
VALUES
    (1,  1, 450.00),
    (1,  2, 600.00),
    (2,  3, 500.00),
    (2,  4, 400.00),
    (3,  5, 750.00),
    (3,  6, 480.00),
    (4,  7, 800.00),
    (4,  8, 420.00),
    (5,  9, 550.00),
    (5, 10, 460.00),
    (6,  1, 520.00),
    (7,  2, 580.00),
    (8,  4, 380.00),
    (9,  5, 650.00),
    (10, 9, 490.00);
SELECT * FROM dbo.Freelancer;
SELECT * FROM dbo.Client;
SELECT * FROM dbo.AISkill;
SELECT * FROM dbo.AIService;
SELECT * FROM dbo.AICategory;
SELECT * FROM dbo.UserAccount;
SELECT * FROM dbo.FreelancerSkill;
SELECT * FROM dbo.FreelancerService;