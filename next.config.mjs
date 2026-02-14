/** @type {import('next').NextConfig} */
const nextConfig = {
    images: {
        domains: ['hcczhjcmqzyifxgpcros.supabase.co', 'lh3.googleusercontent.com'],
        remotePatterns: [
            {
                protocol: 'https',
                hostname: '**.supabase.co',
            },
            {
                protocol: 'https',
                hostname: 'lh3.googleusercontent.com',
            },
        ],
    },
};

export default nextConfig;
