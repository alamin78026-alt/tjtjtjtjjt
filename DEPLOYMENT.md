# VividFlow - ডোমেইন হোস্টিং এবং ডিপ্লয়মেন্ট গাইড

এই ডকুমেন্টটি আপনার VividFlow অ্যাপ্লিকেশন একটি কাস্টম ডোমেইনে হোস্ট করার জন্য সম্পূর্ণ গাইড প্রদান করে।

## প্রি-রিকোয়ারমেন্ট

- ✅ Node.js v18+ ইনস্টল করা
- ✅ npm প্যাকেজ ম্যানেজার
- ✅ GitHub অ্যাকাউন্ট (optional, কিছু সেবার জন্য প্রয়োজন)
- ✅ একটি কাস্টম ডোমেইন (যেমন: vividflow.com)
- ✅ Google Gemini API কী

## ধাপ 1: লোকাল সেটআপ

### 1.1 নির্ভরতা ইনস্টল করুন

\`\`\`bash
npm install
\`\`\`

### 1.2 পরিবেশ ভেরিয়েবল কনফিগার করুন

\`.env\` ফাইল তৈরি করুন রুট ডিরেক্টরিতে:

\`\`\`env
# ডেভেলপমেন্ট কনফিগ
GEMINI_API_KEY=your_gemini_api_key_here
APP_URL=http://localhost:3000
PORT=3000
NODE_ENV=development
\`\`\`

### 1.3 লোকালি টেস্ট করুন

\`\`\`bash
npm run build
npm run start
\`\`\`

ব্রাউজারে খুলুন: http://localhost:3000

---

## ধাপ 2: ডোমেইন সেটআপ

আপনি যেকোনো ডোমেইন রেজিস্ট্রার থেকে একটি ডোমেইন কিন্তে পারেন:
- **Namecheap** - https://www.namecheap.com
- **GoDaddy** - https://www.godaddy.com
- **Bluehost** - https://www.bluehost.com
- **Google Domains** - https://domains.google

### 2.1 ডোমেইন কেনুন

আপনার পছন্দের ডোমেইন নাম কিনুন (উদাহরণ: vividflow.com)

### 2.2 ডিএনএস সেটিংস কনফিগার করুন

আপনার ডোমেইন প্রোভাইডারের ড্যাশবোর্ডে যান এবং DNS রেকর্ড সম্পাদনা করুন:

\`\`\`
A রেকর্ড: আপনার সার্ভারের IP address
CNAME রেকর্ড: অথবা হোস্টিং প্রোভাইডারের নির্দিষ্ট ঠিকানা
\`\`\`

---

## ধাপ 3: ক্লাউড ডিপ্লয়মেন্ট অপশন

আপনার পছন্দ অনুযায়ী একটি অপশন নির্বাচন করুন।

### অপশন A: Vercel (সবচেয়ে সহজ) ⭐ সুপারিশকৃত

#### ধাপ 1: Vercel অ্যাকাউন্ট তৈরি করুন

1. https://vercel.com এ যান
2. GitHub/GitLab দিয়ে সাইন আপ করুন

#### ধাপ 2: GitHub এ রিপোজিটরি পুশ করুন

\`\`\`bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/yourusername/vividflow.git
git push -u origin main
\`\`\`

#### ধাপ 3: Vercel এ ডিপ্লয় করুন

1. Vercel ড্যাশবোর্ডে নতুন প্রজেক্ট তৈরি করুন
2. আপনার GitHub রিপোজিটরি নির্বাচন করুন
3. পরিবেশ ভেরিয়েবল যোগ করুন:
   - \`GEMINI_API_KEY\` = আপনার API কী
   - \`APP_URL\` = https://yourdomain.com (ডিপ্লয়মেন্টের পর)

**বি:দ্র:** যদি `GEMINI_API_KEY` সিক্রেটটি Vercel-এ নেই বা আপনি সিক্রেট রেফারেন্স ব্যবহার করেন তবে ডিপ্লয় ব্যর্থ হতে পারে। সিক্রেট যোগ করার সহজ উপায়:

- Dashboard: Vercel → আপনার প্রজেক্ট → Settings → Environment Variables → Add `GEMINI_API_KEY` এবং মান সেট করুন।
- CLI (প্রাইভেটভাবে সিক্রেট যোগ করতে):

```bash
# একটি সিক্রেট যোগ করুন
vercel secrets add GEMINI_API_KEY "your_gemini_api_key_here"

# তারপর পরিবেশে ভেরিয়েবল হিসেবে যোগ করুন (উদাহরণ: production)
vercel env add GEMINI_API_KEY production
```

এই ধাপগুলো সম্পন্ন করার পরই আপনার প্রকল্পে সিক্রেট রেফারেন্স ব্যবহার করা নিরাপদ।

#### ধাপ 4: কাস্টম ডোমেইন কানেক্ট করুন

1. Vercel প্রজেক্ট সেটিংস → Domains
2. আপনার ডোমেইন নাম যোগ করুন
3. DNS রেকর্ড আপডেট করুন (Vercel দ্বারা নির্দেশিত)
4. DNS প্রসেস সম্পূর্ণ হতে ২৪ ঘন্টা সময় লাগে

**খরচ:** ফ্রি প্ল্যান উপলব্ধ (pro প্ল্যান: মাসিক ২০ ডলার থেকে শুরু)

---

### অপশন B: Railway.app

#### ধাপ 1: Railway অ্যাকাউন্ট তৈরি করুন

https://railway.app এ সাইন আপ করুন

#### ধাপ 2: গিথাব সংযুক্ত করুন

প্রজেক্ট তৈরি করুন এবং আপনার GitHub রিপোজিটরি সংযুক্ত করুন

#### ধাপ 3: পরিবেশ ভেরিয়েবল সেট করুন

\`\`\`
GEMINI_API_KEY=your_key
APP_URL=your-app.railway.app
NODE_ENV=production
\`\`\`

#### ধাপ 4: কাস্টম ডোমেইন যোগ করুন

1. প্রজেক্ট সেটিংস → Custom Domain
2. আপনার ডোমেইন নাম প্রবেশ করুন
3. Railway দ্বারা প্রদত্ত DNS রেকর্ড আপডেট করুন

**খরচ:** প্রতি মাসে \$5 ক্রেডিট ফ্রি (বাকি ব্যবহার হিসাব অনুযায়ী)

---

### অপশন C: Heroku

#### ধাপ 1: Heroku অ্যাকাউন্ট তৈরি করুন

https://www.heroku.com এ সাইন আপ করুন

#### ধাপ 2: Heroku CLI ইনস্টল করুন

\`\`\`bash
# Windows (Chocolatey)
choco install heroku-cli

# macOS
brew tap heroku/brew && brew install heroku

# Linux
curl https://cli-assets.heroku.com/install.sh | sh
\`\`\`

#### ধাপ 3: Heroku এ ডিপ্লয় করুন

\`\`\`bash
heroku login
heroku create your-app-name
heroku config:set GEMINI_API_KEY=your_key
heroku config:set NODE_ENV=production
git push heroku main
\`\`\`

#### ধাপ 4: কাস্টম ডোমেইন যোগ করুন

\`\`\`bash
heroku domains:add www.yourdomain.com
\`\`\`

Heroku দ্বারা প্রদত্ত DNS রেকর্ড ডোমেইন প্রোভাইডারে যোগ করুন।

**খরচ:** \$7+/মাস (ডাইনো ঘন্টা সীমা বাদ)

---

### অপশন D: AWS EC2 + Linux

#### ধাপ 1: EC2 ইন্সট্যান্স তৈরি করুন

1. AWS কনসোলে যান
2. EC2 → Instances → Launch Instance
3. Ubuntu 22.04 LTS নির্বাচন করুন
4. t2.micro (ফ্রি টায়ার) নির্বাচন করুন

#### ধাপ 2: সার্ভারে সংযোগ করুন

\`\`\`bash
ssh -i your-key.pem ubuntu@your-ec2-ip
\`\`\`

#### ধাপ 3: Node.js ইনস্টল করুন

\`\`\`bash
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs
\`\`\`

#### ধাপ 4: অ্যাপ সেটআপ করুন

\`\`\`bash
cd /var/www
git clone https://github.com/yourusername/vividflow.git
cd vividflow
npm install
npm run build
\`\`\`

#### ধাপ 5: PM2 দিয়ে চালান

\`\`\`bash
sudo npm install -g pm2
pm2 start "npm run start" --name vividflow
pm2 startup
pm2 save
\`\`\`

#### ধাপ 6: Nginx কনফিগার করুন

\`\`\`bash
sudo apt-get install nginx
sudo nano /etc/nginx/sites-available/default
\`\`\`

নিম্নলিখিত যোগ করুন:

\`\`\`nginx
server {
    listen 80;
    server_name yourdomain.com www.yourdomain.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host \$host;
        proxy_cache_bypass \$http_upgrade;
    }
}
\`\`\`

#### ধাপ 7: SSL সার্টিফিকেট যুক্ত করুন (Let's Encrypt)

\`\`\`bash
sudo apt-get install certbot python3-certbot-nginx
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com
\`\`\`

#### ধাপ 8: DNS পয়েন্ট করুন

ডোমেইনের DNS A রেকর্ড সেট করুন আপনার EC2 ইলাস্টিক IP এর দিকে।

**খরচ:** \$3-5/মাস (ডোমেইন অতিরিক্ত)

---

## ধাপ 4: ডোমেইন পরবর্তী কনফিগারেশন

### DNS রেকর্ড স্ট্যান্ডার্ড সেটআপ

ডোমেইন প্রোভাইডারে যান এবং এই রেকর্ডগুলি যোগ করুন:

\`\`\`
Type          Name              Value
A             @                 হোস্টিং প্রোভাইডারের IP
CNAME         www               আপনার ডোমেইন অথবা প্রোভাইডারের নির্দেশনা
MX            @                 অপশনাল (ইমেল এর জন্য)
TXT           @                 অপশনাল (Verification এর জন্য)
\`\`\`

### HTTPS সক্ষম করুন

সব আধুনিক হোস্টিং প্রোভাইডার ফ্রি SSL সার্টিফিকেট প্রদান করে।

---

## ধাপ 5: ডিপ্লয়মেন্ট যাচাই করুন

1. আপনার ডোমেইনে ব্রাউজারে যান: https://yourdomain.com
2. অ্যাপ লোড হয় কিনা চেক করুন
3. সব ফিচার কাজ করছে কিনা পরীক্ষা করুন
4. API এন্ডপয়েন্ট টেস্ট করুন:
   - https://yourdomain.com/api/health
   - https://yourdomain.com/api/config

---

## ট্রাবলশুটিং

### সমস্যা: ডোমেইন সংযুক্ত নয় (404 ত্রুটি)

**সমাধান:**
1. DNS প্রপাগেশন ২৪ ঘন্টা অপেক্ষা করুন
2. DNS রেকর্ড সঠিক কিনা চেক করুন: \`nslookup yourdomain.com\`
3. পরিবেশ ভেরিয়েবল চেক করুন

### সমস্যা: সার্ভার এরর 500

**সমাধান:**
1. হোস্টিং প্রোভাইডারের লগ চেক করুন
2. পরিবেশ ভেরিয়েবল সেট করা আছে কিনা যাচাই করুন
3. GEMINI_API_KEY সঠিক কিনা চেক করুন

### সমস্যা: HTTPS কাজ করছে না

**সমাধান:**
1. SSL সার্টিফিকেট ইনস্টল করা আছে কিনা চেক করুন
2. ব্রাউজার ক্যাশ ক্লিয়ার করুন
3. HTTPS রিডিরেক্ট চেক করুন

---

## পারফরম্যান্স অপটিমাইজেশন

- ✅ CDN ব্যবহার করুন (Vercel এতে অন্তর্ভুক্ত)
- ✅ ছবি অপটিমাইজ করুন
- ✅ Gzip কম্প্রেশন সক্ষম করুন
- ✅ Cache পলিসি সেট করুন
- ✅ ডেটাবেস ইন্ডেক্স অপটিমাইজ করুন

---

## নিরাপত্তা টিপস

- ✅ সর্বদা HTTPS ব্যবহার করুন
- ✅ পরিবেশ ভেরিয়েবল সুরক্ষিত রাখুন
- ✅ নিয়মিত ডিপেন্ডেন্সি আপডেট করুন
- ✅ সংবেদনশীল ডেটা .env ফাইল ব্যবহার করুন
- ✅ নিয়মিত সিকিউরিটি আপডেট পরীক্ষা করুন

---

## সমর্থন এবং সম্পদ

- GitHub: https://github.com/yourusername/vividflow
- Vercel ডকুমেন্ট: https://vercel.com/docs
- Google Gemini API: https://ai.google.dev
- Node.js ডকুমেন্ট: https://nodejs.org/docs

---

**যেকোনো সমস্যা হলে**, GitHub ইস্যু খুলুন অথবা যোগাযোগ করুন।

হ্যাপি ডিপ্লয়িং! 🚀
