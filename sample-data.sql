-- Sample Data for Aayush Panthi Portfolio
-- Run this in Supabase SQL Editor to populate demo content

-- Sample Projects
INSERT INTO projects (title, description, image_url, github_url, demo_url) VALUES
(
  'Premium Portfolio Website',
  'A stunning portfolio website built with Next.js, Supabase, and Framer Motion. Features cinematic intro, admin panel, and full authentication.',
  'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=800',
  'https://github.com/aayushpanthi/portfolio',
  'https://aayushpanthi.vercel.app'
),
(
  'Task Management App',
  'Modern task manager with drag-and-drop, dark mode, and real-time sync. Built with React and Firebase.',
  'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?w=800',
  'https://github.com/aayushpanthi/task-app',
  'https://taskmanager-demo.vercel.app'
),
(
  'Weather Dashboard',
  'Beautiful weather app with animated backgrounds based on weather conditions. Uses OpenWeather API.',
  'https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?w=800',
  'https://github.com/aayushpanthi/weather-dashboard',
  'https://weather-aayush.vercel.app'
),
(
  'E-Learning Platform',
  'Educational platform with video courses, quizzes, and progress tracking. Built with Next.js and MongoDB.',
  'https://images.unsplash.com/photo-1501504905252-473c47e087f8?w=800',
  'https://github.com/aayushpanthi/elearning',
  'https://elearning-demo.vercel.app'
);

-- Sample Skills
INSERT INTO skills (skill_name, percentage, icon) VALUES
('HTML/CSS', 90, '🎨'),
('JavaScript', 85, '⚡'),
('React', 80, '⚛️'),
('Next.js', 75, '▲'),
('TypeScript', 70, '📘'),
('Tailwind CSS', 88, '🎨'),
('Node.js', 65, '🟢'),
('Supabase', 72, '⚡'),
('Git/GitHub', 82, '📦'),
('UI/UX Design', 78, '✨'),
('Figma', 75, '🎯'),
('Responsive Design', 92, '📱');

-- Sample Blog Post (Optional - for future use)
-- Uncomment if you want a demo blog post
-- Make sure to replace 'YOUR_USER_ID' with actual user ID after signup

-- INSERT INTO blogs (title, content, author_id) VALUES
-- (
--   'My Journey into Web Development',
--   'As a Class 10 student, I discovered my passion for creating beautiful websites...',
--   'YOUR_USER_ID'
-- );

-- Verify data inserted successfully
SELECT 'Projects' as table_name, COUNT(*) as count FROM projects
UNION ALL
SELECT 'Skills', COUNT(*) FROM skills
UNION ALL
SELECT 'Site Settings', COUNT(*) FROM site_settings;
