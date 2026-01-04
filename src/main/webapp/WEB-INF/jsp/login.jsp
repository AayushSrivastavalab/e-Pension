<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Ecomitra</title>
    <style>
        /* ========== BASE STYLES ========== */
        body {
            margin: 0;
            font-family: system-ui, Arial, sans-serif;
            background: linear-gradient(to bottom right, #f0fdf4, #eff6ff);
            color: #213547;
        }
        a { text-decoration: none; }
        button { cursor: pointer; }

        /* ========== NAVBAR ========== */
        nav {
            background: #fff;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            position: sticky; top:0; z-index:50;
        }
        nav .container {
            max-width: 1100px; margin:0 auto; padding:0 16px;
            display:flex; justify-content:space-between; align-items:center;
            height:64px;
        }
        nav .logo { display:flex; align-items:center; font-weight:bold; font-size:20px; color:#166534; }
        nav .menu { display:flex; gap:20px; }
        nav .menu a { color:#374151; font-size:14px; font-weight:500; }
        nav .menu a:hover { color:#16a34a; }
        nav .lang-btn {
            background:#dcfce7; color:#166534; border:none;
            padding:4px 12px; border-radius:20px; font-size:14px; margin-right:8px;
        }
        nav .mobile-toggle { display:none; background:none; border:none; font-size:22px; }
        .mobile-menu {
            display:none; background:#fff; border-top:1px solid #e5e7eb; padding:12px;
        }
        .mobile-menu a { display:block; padding:8px 0; color:#374151; }

        /* Responsive */
        @media(max-width:768px){
            nav .menu { display:none; }
            nav .mobile-toggle { display:block; }
            .mobile-menu.show { display:block; }
        }

        /* ========== HERO ========== */
        .hero {
            position:relative; text-align:center; padding:80px 20px;
            background: linear-gradient(to right, #22c55e, #3b82f6);
            color:white;
        }
        .hero h1 { font-size:40px; margin-bottom:20px; }
        .hero p { font-size:20px; margin-bottom:24px; }
        .hero .actions button {
            margin:8px; padding:12px 24px; border-radius:30px;
            font-weight:600; border:none; font-size:16px;
            box-shadow:0 4px 8px rgba(0,0,0,0.2);
        }
        .btn-white { background:#fff; color:#16a34a; }
        .btn-green { background:#16a34a; color:#fff; }

        /* ========== FEATURES ========== */
        .features { padding:60px 20px; text-align:center; }
        .features h2 { font-size:28px; margin-bottom:40px; }
        .grid { display:grid; gap:20px; grid-template-columns:repeat(auto-fit, minmax(280px,1fr)); }
        .card {
            background:#fff; border-radius:12px; padding:20px;
            box-shadow:0 2px 6px rgba(0,0,0,0.1); text-align:left;
            border-left:4px solid #3b82f6;
        }
        .card h3 { margin:12px 0; font-size:18px; }
        .card p { color:#4b5563; }

        /* ========== WHY SECTION ========== */
        .why { background:linear-gradient(to right,#dcfce7,#dbeafe); padding:60px 20px; }
        .why h2 { text-align:center; font-size:28px; margin-bottom:40px; }
        .why .point { display:flex; align-items:center; margin-bottom:20px; gap:12px; }
        .why .point-icon {
            width:40px; height:40px; border-radius:50%; display:flex;
            align-items:center; justify-content:center;
        }

        /* ========== CTA SECTION ========== */
        .cta { background:linear-gradient(to right,#16a34a,#2563eb); padding:60px 20px; text-align:center; color:#fff; }
        .cta h2 { font-size:28px; margin-bottom:20px; }
        .cta button {
            margin:8px; padding:12px 24px; border-radius:30px; font-weight:600; font-size:16px;
            border:none;
        }
        .cta .btn-white { color:#16a34a; }
        .cta .btn-outline { background:#22c55e; border:2px solid #fff; }

        /* ========== FOOTER ========== */
        footer { background:#1f2937; color:white; padding:20px; text-align:center; }
    </style>
</head>
<body>

<!-- NAV -->
<nav>
    <div class="container">
        <div class="logo">🌱 Ecomitra</div>
        <div class="menu">
            <a href="#">Home</a>
            <a href="#">Login</a>
            <a href="#">Dashboard</a>
            <a href="#">Game</a>
            <a href="#">Quizzes</a>
            <a href="#">About</a>
        </div>
        <div>
            <button class="lang-btn" id="langToggle">हिं</button>
            <button class="mobile-toggle" id="menuToggle">☰</button>
        </div>
    </div>
    <div class="mobile-menu" id="mobileMenu">
        <a href="#">Home</a>
        <a href="#">Login</a>
        <a href="#">Dashboard</a>
        <a href="#">Game</a>
        <a href="#">Quizzes</a>
        <a href="#">About</a>
    </div>
</nav>

<!-- HERO -->
<section class="hero">
    <h1 id="heroTitle">Ecomitra – Together for a Greener Tomorrow</h1>
    <p id="heroSub">An interactive, gamified platform for students to learn sustainability in a fun way.</p>
    <div class="actions">
        <button class="btn-white" id="loginBtn">Login</button>
        <button class="btn-green" id="exploreBtn">Explore Games</button>
    </div>
</section>

<!-- FEATURES -->
<section class="features">
    <h2 id="featTitle">Our Features</h2>
    <div class="grid">
        <div class="card">
            <h3 id="feat1Title">Login / Sign Up</h3>
            <p id="feat1Desc">Secure access with personalized dashboard tracking your progress and achievements.</p>
        </div>
        <div class="card">
            <h3 id="feat2Title">Dashboard</h3>
            <p id="feat2Desc">Track eco-points, completed challenges, and compare progress with classmates.</p>
        </div>
        <div class="card">
            <h3 id="feat3Title">Interactive Games</h3>
            <p id="feat3Desc">Learn waste segregation and recycling through fun drag & drop games.</p>
        </div>
        <div class="card">
            <h3 id="feat4Title">Fun Quizzes</h3>
            <p id="feat4Desc">Challenge yourself with questions about climate change and sustainability.</p>
        </div>
    </div>
</section>

<!-- WHY -->
<section class="why">
    <h2 id="whyTitle">Why Choose Ecomitra?</h2>
    <div class="point"><div class="point-icon" style="background:#fecaca;">📘</div><p id="why1">Environmental education in India is mostly textbook-based</p></div>
    <div class="point"><div class="point-icon" style="background:#bfdbfe;">🎯</div><p id="why2">Students need real-world applications and hands-on learning</p></div>
    <div class="point"><div class="point-icon" style="background:#bbf7d0;">🏆</div><p id="why3">Experiential learning bridging theory and action</p></div>
    <div class="point"><div class="point-icon" style="background:#e9d5ff;">👥</div><p id="why4">Small steps leading to big impact on communities</p></div>
</section>

<!-- CTA -->
<section class="cta">
    <h2 id="ctaTitle">Join the Movement!</h2>
    <p id="ctaSub">Play, Learn, and Act for the planet with Ecomitra</p>
    <p id="ctaDesc">Together, let's build a sustainable future — one game, one quiz, one habit at a time.</p>
    <button class="btn-white" id="playBtn">Start Playing</button>
    <button class="btn-outline" id="learnBtn">Learn More</button>
</section>

<!-- FOOTER -->
<footer>
    <p id="footer">Made with ❤️ by Team teamhactrix (SIH 2025)</p>
</footer>

<!-- JS -->
<script>
    // MOBILE MENU TOGGLE
    const menuToggle = document.getElementById('menuToggle');
    const mobileMenu = document.getElementById('mobileMenu');
    menuToggle.addEventListener('click', () => {
        mobileMenu.classList.toggle('show');
    });

    // LANGUAGE TOGGLE
    const langToggle = document.getElementById('langToggle');
    let currentLang = 'en';

    const translations = {
        en: {
            heroTitle: "Ecomitra – Together for a Greener Tomorrow",
            heroSub: "An interactive, gamified platform for students to learn sustainability in a fun way.",
            loginBtn: "Login",
            exploreBtn: "Explore Games",
            featTitle: "Our Features",
            feat1Title: "Login / Sign Up", feat1Desc: "Secure access with personalized dashboard tracking your progress and achievements.",
            feat2Title: "Dashboard", feat2Desc: "Track eco-points, completed challenges, and compare progress with classmates.",
            feat3Title: "Interactive Games", feat3Desc: "Learn waste segregation and recycling through fun drag & drop games.",
            feat4Title: "Fun Quizzes", feat4Desc: "Challenge yourself with questions about climate change and sustainability.",
            whyTitle: "Why Choose Ecomitra?",
            why1: "Environmental education in India is mostly textbook-based",
            why2: "Students need real-world applications and hands-on learning",
            why3: "Experiential learning bridging theory and action",
            why4: "Small steps leading to big impact on communities",
            ctaTitle: "Join the Movement!", ctaSub: "Play, Learn, and Act for the planet with Ecomitra",
            ctaDesc: "Together, let's build a sustainable future — one game, one quiz, one habit at a time.",
            playBtn: "Start Playing", learnBtn: "Learn More",
            footer: "Made with ❤️ by Team teamhactrix (SIH 2025)"
        },
        hi: {
            heroTitle: "इकोमित्र – हरित कल के लिए साथ",
            heroSub: "छात्रों के लिए एक इंटरैक्टिव, गेमीफाइड प्लेटफॉर्म जो मज़ेदार तरीके से स्थिरता सिखाता है।",
            loginBtn: "लॉगिन",
            exploreBtn: "गेम्स देखें",
            featTitle: "हमारी सुविधाएं",
            feat1Title: "लॉगिन / साइन अप", feat1Desc: "व्यक्तिगत डैशबोर्ड के साथ सुरक्षित पहुंच जो आपकी प्रगति को ट्रैक करता है।",
            feat2Title: "डैशबोर्ड", feat2Desc: "इको-पॉइंट्स, पूरी चुनौतियों को ट्रैक करें और सहपाठियों से तुलना करें।",
            feat3Title: "इंटरैक्टिव गेम्स", feat3Desc: "मज़ेदार ड्रैग एंड ड्रॉप गेम्स के माध्यम से कचरा अलगाव और रीसाइक्लिंग सीखें।",
            feat4Title: "मज़ेदार क्विज़", feat4Desc: "जलवायु परिवर्तन और स्थिरता के बारे में सवालों से खुद को चुनौती दें।",
            whyTitle: "इकोमित्र क्यों चुनें?",
            why1: "भारत में पर्यावरण शिक्षा ज्यादातर किताबी है",
            why2: "छात्रों को वास्तविक दुनिया के अनुप्रयोग चाहिए",
            why3: "सिद्धांत और कार्य के बीच सेतु का काम करने वाली शिक्षा",
            why4: "छोटे कदम समुदायों पर बड़ा प्रभाव डालते हैं",
            ctaTitle: "आंदोलन में शामिल हों!", ctaSub: "इकोमित्र के साथ खेलें, सीखें और ग्रह के लिए कार्य करें",
            ctaDesc: "आइए मिलकर एक स्थायी भविष्य बनाएं — एक खेल, एक क्विज़, एक आदत के साथ।",
            playBtn: "खेलना शुरू करें", learnBtn: "और जानें",
            footer: "टीम teamhactrix (SIH 2025) द्वारा ❤️ के साथ बनाया गया"
        }
    };

    langToggle.addEventListener('click', () => {
        currentLang = currentLang === 'en' ? 'hi' : 'en';
        const t = translations[currentLang];
        document.getElementById('heroTitle').textContent = t.heroTitle;
        document.getElementById('heroSub').textContent = t.heroSub;
        document.getElementById('loginBtn').textContent = t.loginBtn;
        document.getElementById('exploreBtn').textContent = t.exploreBtn;
        document.getElementById('featTitle').textContent = t.featTitle;
        document.getElementById('feat1Title').textContent = t.feat1Title;
        document.getElementById('feat1Desc').textContent = t.feat1Desc;
        document.getElementById('feat2Title').textContent = t.feat2Title;
        document.getElementById('feat2Desc').textContent = t.feat2Desc;
        document.getElementById('feat3Title').textContent = t.feat3Title;
        document.getElementById('feat3Desc').textContent = t.feat3Desc;
        document.getElementById('feat4Title').textContent = t.feat4Title;
        document.getElementById('feat4Desc').textContent = t.feat4Desc;
        document.getElementById('whyTitle').textContent = t.whyTitle;
        document.getElementById('why1').textContent = t.why1;
        document.getElementById('why2').textContent = t.why2;
        document.getElementById('why3').textContent = t.why3;
        document.getElementById('why4').textContent = t.why4;
        document.getElementById('ctaTitle').textContent = t.ctaTitle;
        document.getElementById('ctaSub').textContent = t.ctaSub;
        document.getElementById('ctaDesc').textContent = t.ctaDesc;
        document.getElementById('playBtn').textContent = t.playBtn;
        document.getElementById('learnBtn').textContent = t.learnBtn;
        document.getElementById('footer').textContent = t.footer;
        langToggle.textContent = currentLang === 'en' ? 'हिं' : 'EN';
    });
</script>
</body>
</html>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Ecomitra</title>
    <style>
        /* ========== BASE STYLES ========== */
        body {
            margin: 0;
            font-family: system-ui, Arial, sans-serif;
            background: linear-gradient(to bottom right, #f0fdf4, #eff6ff);
            color: #213547;
        }
        a { text-decoration: none; }
        button { cursor: pointer; }

        /* ========== NAVBAR ========== */
        nav {
            background: #fff;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            position: sticky; top:0; z-index:50;
        }
        nav .container {
            max-width: 1100px; margin:0 auto; padding:0 16px;
            display:flex; justify-content:space-between; align-items:center;
            height:64px;
        }
        nav .logo { display:flex; align-items:center; font-weight:bold; font-size:20px; color:#166534; }
        nav .menu { display:flex; gap:20px; }
        nav .menu a { color:#374151; font-size:14px; font-weight:500; }
        nav .menu a:hover { color:#16a34a; }
        nav .lang-btn {
            background:#dcfce7; color:#166534; border:none;
            padding:4px 12px; border-radius:20px; font-size:14px; margin-right:8px;
        }
        nav .mobile-toggle { display:none; background:none; border:none; font-size:22px; }
        .mobile-menu {
            display:none; background:#fff; border-top:1px solid #e5e7eb; padding:12px;
        }
        .mobile-menu a { display:block; padding:8px 0; color:#374151; }

        /* Responsive */
        @media(max-width:768px){
            nav .menu { display:none; }
            nav .mobile-toggle { display:block; }
            .mobile-menu.show { display:block; }
        }

        /* ========== HERO ========== */
        .hero {
            position:relative; text-align:center; padding:80px 20px;
            background: linear-gradient(to right, #22c55e, #3b82f6);
            color:white;
        }
        .hero h1 { font-size:40px; margin-bottom:20px; }
        .hero p { font-size:20px; margin-bottom:24px; }
        .hero .actions button {
            margin:8px; padding:12px 24px; border-radius:30px;
            font-weight:600; border:none; font-size:16px;
            box-shadow:0 4px 8px rgba(0,0,0,0.2);
        }
        .btn-white { background:#fff; color:#16a34a; }
        .btn-green { background:#16a34a; color:#fff; }

        /* ========== FEATURES ========== */
        .features { padding:60px 20px; text-align:center; }
        .features h2 { font-size:28px; margin-bottom:40px; }
        .grid { display:grid; gap:20px; grid-template-columns:repeat(auto-fit, minmax(280px,1fr)); }
        .card {
            background:#fff; border-radius:12px; padding:20px;
            box-shadow:0 2px 6px rgba(0,0,0,0.1); text-align:left;
            border-left:4px solid #3b82f6;
        }
        .card h3 { margin:12px 0; font-size:18px; }
        .card p { color:#4b5563; }

        /* ========== WHY SECTION ========== */
        .why { background:linear-gradient(to right,#dcfce7,#dbeafe); padding:60px 20px; }
        .why h2 { text-align:center; font-size:28px; margin-bottom:40px; }
        .why .point { display:flex; align-items:center; margin-bottom:20px; gap:12px; }
        .why .point-icon {
            width:40px; height:40px; border-radius:50%; display:flex;
            align-items:center; justify-content:center;
        }

        /* ========== CTA SECTION ========== */
        .cta { background:linear-gradient(to right,#16a34a,#2563eb); padding:60px 20px; text-align:center; color:#fff; }
        .cta h2 { font-size:28px; margin-bottom:20px; }
        .cta button {
            margin:8px; padding:12px 24px; border-radius:30px; font-weight:600; font-size:16px;
            border:none;
        }
        .cta .btn-white { color:#16a34a; }
        .cta .btn-outline { background:#22c55e; border:2px solid #fff; }

        /* ========== FOOTER ========== */
        footer { background:#1f2937; color:white; padding:20px; text-align:center; }
    </style>
</head>
<body>

<!-- NAV -->
<nav>
    <div class="container">
        <div class="logo">🌱 Ecomitra</div>
        <div class="menu">
            <a href="#">Home</a>
            <a href="#">Login</a>
            <a href="#">Dashboard</a>
            <a href="#">Game</a>
            <a href="#">Quizzes</a>
            <a href="#">About</a>
        </div>
        <div>
            <button class="lang-btn" id="langToggle">हिं</button>
            <button class="mobile-toggle" id="menuToggle">☰</button>
        </div>
    </div>
    <div class="mobile-menu" id="mobileMenu">
        <a href="#">Home</a>
        <a href="#">Login</a>
        <a href="#">Dashboard</a>
        <a href="#">Game</a>
        <a href="#">Quizzes</a>
        <a href="#">About</a>
    </div>
</nav>

<!-- HERO -->
<section class="hero">
    <h1 id="heroTitle">Ecomitra – Together for a Greener Tomorrow</h1>
    <p id="heroSub">An interactive, gamified platform for students to learn sustainability in a fun way.</p>
    <div class="actions">
        <button class="btn-white" id="loginBtn">Login</button>
        <button class="btn-green" id="exploreBtn">Explore Games</button>
    </div>
</section>

<!-- FEATURES -->
<section class="features">
    <h2 id="featTitle">Our Features</h2>
    <div class="grid">
        <div class="card">
            <h3 id="feat1Title">Login / Sign Up</h3>
            <p id="feat1Desc">Secure access with personalized dashboard tracking your progress and achievements.</p>
        </div>
        <div class="card">
            <h3 id="feat2Title">Dashboard</h3>
            <p id="feat2Desc">Track eco-points, completed challenges, and compare progress with classmates.</p>
        </div>
        <div class="card">
            <h3 id="feat3Title">Interactive Games</h3>
            <p id="feat3Desc">Learn waste segregation and recycling through fun drag & drop games.</p>
        </div>
        <div class="card">
            <h3 id="feat4Title">Fun Quizzes</h3>
            <p id="feat4Desc">Challenge yourself with questions about climate change and sustainability.</p>
        </div>
    </div>
</section>

<!-- WHY -->
<section class="why">
    <h2 id="whyTitle">Why Choose Ecomitra?</h2>
    <div class="point"><div class="point-icon" style="background:#fecaca;">📘</div><p id="why1">Environmental education in India is mostly textbook-based</p></div>
    <div class="point"><div class="point-icon" style="background:#bfdbfe;">🎯</div><p id="why2">Students need real-world applications and hands-on learning</p></div>
    <div class="point"><div class="point-icon" style="background:#bbf7d0;">🏆</div><p id="why3">Experiential learning bridging theory and action</p></div>
    <div class="point"><div class="point-icon" style="background:#e9d5ff;">👥</div><p id="why4">Small steps leading to big impact on communities</p></div>
</section>

<!-- CTA -->
<section class="cta">
    <h2 id="ctaTitle">Join the Movement!</h2>
    <p id="ctaSub">Play, Learn, and Act for the planet with Ecomitra</p>
    <p id="ctaDesc">Together, let's build a sustainable future — one game, one quiz, one habit at a time.</p>
    <button class="btn-white" id="playBtn">Start Playing</button>
    <button class="btn-outline" id="learnBtn">Learn More</button>
</section>

<!-- FOOTER -->
<footer>
    <p id="footer">Made with ❤️ by Team teamhactrix (SIH 2025)</p>
</footer>

<!-- JS -->
<script>
    // MOBILE MENU TOGGLE
    const menuToggle = document.getElementById('menuToggle');
    const mobileMenu = document.getElementById('mobileMenu');
    menuToggle.addEventListener('click', () => {
        mobileMenu.classList.toggle('show');
    });

    // LANGUAGE TOGGLE
    const langToggle = document.getElementById('langToggle');
    let currentLang = 'en';

    const translations = {
        en: {
            heroTitle: "Ecomitra – Together for a Greener Tomorrow",
            heroSub: "An interactive, gamified platform for students to learn sustainability in a fun way.",
            loginBtn: "Login",
            exploreBtn: "Explore Games",
            featTitle: "Our Features",
            feat1Title: "Login / Sign Up", feat1Desc: "Secure access with personalized dashboard tracking your progress and achievements.",
            feat2Title: "Dashboard", feat2Desc: "Track eco-points, completed challenges, and compare progress with classmates.",
            feat3Title: "Interactive Games", feat3Desc: "Learn waste segregation and recycling through fun drag & drop games.",
            feat4Title: "Fun Quizzes", feat4Desc: "Challenge yourself with questions about climate change and sustainability.",
            whyTitle: "Why Choose Ecomitra?",
            why1: "Environmental education in India is mostly textbook-based",
            why2: "Students need real-world applications and hands-on learning",
            why3: "Experiential learning bridging theory and action",
            why4: "Small steps leading to big impact on communities",
            ctaTitle: "Join the Movement!", ctaSub: "Play, Learn, and Act for the planet with Ecomitra",
            ctaDesc: "Together, let's build a sustainable future — one game, one quiz, one habit at a time.",
            playBtn: "Start Playing", learnBtn: "Learn More",
            footer: "Made with ❤️ by Team teamhactrix (SIH 2025)"
        },
        hi: {
            heroTitle: "इकोमित्र – हरित कल के लिए साथ",
            heroSub: "छात्रों के लिए एक इंटरैक्टिव, गेमीफाइड प्लेटफॉर्म जो मज़ेदार तरीके से स्थिरता सिखाता है।",
            loginBtn: "लॉगिन",
            exploreBtn: "गेम्स देखें",
            featTitle: "हमारी सुविधाएं",
            feat1Title: "लॉगिन / साइन अप", feat1Desc: "व्यक्तिगत डैशबोर्ड के साथ सुरक्षित पहुंच जो आपकी प्रगति को ट्रैक करता है।",
            feat2Title: "डैशबोर्ड", feat2Desc: "इको-पॉइंट्स, पूरी चुनौतियों को ट्रैक करें और सहपाठियों से तुलना करें।",
            feat3Title: "इंटरैक्टिव गेम्स", feat3Desc: "मज़ेदार ड्रैग एंड ड्रॉप गेम्स के माध्यम से कचरा अलगाव और रीसाइक्लिंग सीखें।",
            feat4Title: "मज़ेदार क्विज़", feat4Desc: "जलवायु परिवर्तन और स्थिरता के बारे में सवालों से खुद को चुनौती दें।",
            whyTitle: "इकोमित्र क्यों चुनें?",
            why1: "भारत में पर्यावरण शिक्षा ज्यादातर किताबी है",
            why2: "छात्रों को वास्तविक दुनिया के अनुप्रयोग चाहिए",
            why3: "सिद्धांत और कार्य के बीच सेतु का काम करने वाली शिक्षा",
            why4: "छोटे कदम समुदायों पर बड़ा प्रभाव डालते हैं",
            ctaTitle: "आंदोलन में शामिल हों!", ctaSub: "इकोमित्र के साथ खेलें, सीखें और ग्रह के लिए कार्य करें",
            ctaDesc: "आइए मिलकर एक स्थायी भविष्य बनाएं — एक खेल, एक क्विज़, एक आदत के साथ।",
            playBtn: "खेलना शुरू करें", learnBtn: "और जानें",
            footer: "टीम teamhactrix (SIH 2025) द्वारा ❤️ के साथ बनाया गया"
        }
    };

    langToggle.addEventListener('click', () => {
        currentLang = currentLang === 'en' ? 'hi' : 'en';
        const t = translations[currentLang];
        document.getElementById('heroTitle').textContent = t.heroTitle;
        document.getElementById('heroSub').textContent = t.heroSub;
        document.getElementById('loginBtn').textContent = t.loginBtn;
        document.getElementById('exploreBtn').textContent = t.exploreBtn;
        document.getElementById('featTitle').textContent = t.featTitle;
        document.getElementById('feat1Title').textContent = t.feat1Title;
        document.getElementById('feat1Desc').textContent = t.feat1Desc;
        document.getElementById('feat2Title').textContent = t.feat2Title;
        document.getElementById('feat2Desc').textContent = t.feat2Desc;
        document.getElementById('feat3Title').textContent = t.feat3Title;
        document.getElementById('feat3Desc').textContent = t.feat3Desc;
        document.getElementById('feat4Title').textContent = t.feat4Title;
        document.getElementById('feat4Desc').textContent = t.feat4Desc;
        document.getElementById('whyTitle').textContent = t.whyTitle;
        document.getElementById('why1').textContent = t.why1;
        document.getElementById('why2').textContent = t.why2;
        document.getElementById('why3').textContent = t.why3;
        document.getElementById('why4').textContent = t.why4;
        document.getElementById('ctaTitle').textContent = t.ctaTitle;
        document.getElementById('ctaSub').textContent = t.ctaSub;
        document.getElementById('ctaDesc').textContent = t.ctaDesc;
        document.getElementById('playBtn').textContent = t.playBtn;
        document.getElementById('learnBtn').textContent = t.learnBtn;
        document.getElementById('footer').textContent = t.footer;
        langToggle.textContent = currentLang === 'en' ? 'हिं' : 'EN';
    });
</script>
</body>
</html>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Ecomitra</title>
    <style>
        /* ========== BASE STYLES ========== */
        body {
            margin: 0;
            font-family: system-ui, Arial, sans-serif;
            background: linear-gradient(to bottom right, #f0fdf4, #eff6ff);
            color: #213547;
        }
        a { text-decoration: none; }
        button { cursor: pointer; }

        /* ========== NAVBAR ========== */
        nav {
            background: #fff;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            position: sticky; top:0; z-index:50;
        }
        nav .container {
            max-width: 1100px; margin:0 auto; padding:0 16px;
            display:flex; justify-content:space-between; align-items:center;
            height:64px;
        }
        nav .logo { display:flex; align-items:center; font-weight:bold; font-size:20px; color:#166534; }
        nav .menu { display:flex; gap:20px; }
        nav .menu a { color:#374151; font-size:14px; font-weight:500; }
        nav .menu a:hover { color:#16a34a; }
        nav .lang-btn {
            background:#dcfce7; color:#166534; border:none;
            padding:4px 12px; border-radius:20px; font-size:14px; margin-right:8px;
        }
        nav .mobile-toggle { display:none; background:none; border:none; font-size:22px; }
        .mobile-menu {
            display:none; background:#fff; border-top:1px solid #e5e7eb; padding:12px;
        }
        .mobile-menu a { display:block; padding:8px 0; color:#374151; }

        /* Responsive */
        @media(max-width:768px){
            nav .menu { display:none; }
            nav .mobile-toggle { display:block; }
            .mobile-menu.show { display:block; }
        }

        /* ========== HERO ========== */
        .hero {
            position:relative; text-align:center; padding:80px 20px;
            background: linear-gradient(to right, #22c55e, #3b82f6);
            color:white;
        }
        .hero h1 { font-size:40px; margin-bottom:20px; }
        .hero p { font-size:20px; margin-bottom:24px; }
        .hero .actions button {
            margin:8px; padding:12px 24px; border-radius:30px;
            font-weight:600; border:none; font-size:16px;
            box-shadow:0 4px 8px rgba(0,0,0,0.2);
        }
        .btn-white { background:#fff; color:#16a34a; }
        .btn-green { background:#16a34a; color:#fff; }

        /* ========== FEATURES ========== */
        .features { padding:60px 20px; text-align:center; }
        .features h2 { font-size:28px; margin-bottom:40px; }
        .grid { display:grid; gap:20px; grid-template-columns:repeat(auto-fit, minmax(280px,1fr)); }
        .card {
            background:#fff; border-radius:12px; padding:20px;
            box-shadow:0 2px 6px rgba(0,0,0,0.1); text-align:left;
            border-left:4px solid #3b82f6;
        }
        .card h3 { margin:12px 0; font-size:18px; }
        .card p { color:#4b5563; }

        /* ========== WHY SECTION ========== */
        .why { background:linear-gradient(to right,#dcfce7,#dbeafe); padding:60px 20px; }
        .why h2 { text-align:center; font-size:28px; margin-bottom:40px; }
        .why .point { display:flex; align-items:center; margin-bottom:20px; gap:12px; }
        .why .point-icon {
            width:40px; height:40px; border-radius:50%; display:flex;
            align-items:center; justify-content:center;
        }

        /* ========== CTA SECTION ========== */
        .cta { background:linear-gradient(to right,#16a34a,#2563eb); padding:60px 20px; text-align:center; color:#fff; }
        .cta h2 { font-size:28px; margin-bottom:20px; }
        .cta button {
            margin:8px; padding:12px 24px; border-radius:30px; font-weight:600; font-size:16px;
            border:none;
        }
        .cta .btn-white { color:#16a34a; }
        .cta .btn-outline { background:#22c55e; border:2px solid #fff; }

        /* ========== FOOTER ========== */
        footer { background:#1f2937; color:white; padding:20px; text-align:center; }
    </style>
</head>
<body>

<!-- NAV -->
<nav>
    <div class="container">
        <div class="logo">🌱 Ecomitra</div>
        <div class="menu">
            <a href="#">Home</a>
            <a href="#">Login</a>
            <a href="#">Dashboard</a>
            <a href="#">Game</a>
            <a href="#">Quizzes</a>
            <a href="#">About</a>
        </div>
        <div>
            <button class="lang-btn" id="langToggle">हिं</button>
            <button class="mobile-toggle" id="menuToggle">☰</button>
        </div>
    </div>
    <div class="mobile-menu" id="mobileMenu">
        <a href="#">Home</a>
        <a href="#">Login</a>
        <a href="#">Dashboard</a>
        <a href="#">Game</a>
        <a href="#">Quizzes</a>
        <a href="#">About</a>
    </div>
</nav>

<!-- HERO -->
<section class="hero">
    <h1 id="heroTitle">Ecomitra – Together for a Greener Tomorrow</h1>
    <p id="heroSub">An interactive, gamified platform for students to learn sustainability in a fun way.</p>
    <div class="actions">
        <button class="btn-white" id="loginBtn">Login</button>
        <button class="btn-green" id="exploreBtn">Explore Games</button>
    </div>
</section>

<!-- FEATURES -->
<section class="features">
    <h2 id="featTitle">Our Features</h2>
    <div class="grid">
        <div class="card">
            <h3 id="feat1Title">Login / Sign Up</h3>
            <p id="feat1Desc">Secure access with personalized dashboard tracking your progress and achievements.</p>
        </div>
        <div class="card">
            <h3 id="feat2Title">Dashboard</h3>
            <p id="feat2Desc">Track eco-points, completed challenges, and compare progress with classmates.</p>
        </div>
        <div class="card">
            <h3 id="feat3Title">Interactive Games</h3>
            <p id="feat3Desc">Learn waste segregation and recycling through fun drag & drop games.</p>
        </div>
        <div class="card">
            <h3 id="feat4Title">Fun Quizzes</h3>
            <p id="feat4Desc">Challenge yourself with questions about climate change and sustainability.</p>
        </div>
    </div>
</section>

<!-- WHY -->
<section class="why">
    <h2 id="whyTitle">Why Choose Ecomitra?</h2>
    <div class="point"><div class="point-icon" style="background:#fecaca;">📘</div><p id="why1">Environmental education in India is mostly textbook-based</p></div>
    <div class="point"><div class="point-icon" style="background:#bfdbfe;">🎯</div><p id="why2">Students need real-world applications and hands-on learning</p></div>
    <div class="point"><div class="point-icon" style="background:#bbf7d0;">🏆</div><p id="why3">Experiential learning bridging theory and action</p></div>
    <div class="point"><div class="point-icon" style="background:#e9d5ff;">👥</div><p id="why4">Small steps leading to big impact on communities</p></div>
</section>

<!-- CTA -->
<section class="cta">
    <h2 id="ctaTitle">Join the Movement!</h2>
    <p id="ctaSub">Play, Learn, and Act for the planet with Ecomitra</p>
    <p id="ctaDesc">Together, let's build a sustainable future — one game, one quiz, one habit at a time.</p>
    <button class="btn-white" id="playBtn">Start Playing</button>
    <button class="btn-outline" id="learnBtn">Learn More</button>
</section>

<!-- FOOTER -->
<footer>
    <p id="footer">Made with ❤️ by Team teamhactrix (SIH 2025)</p>
</footer>

<!-- JS -->
<script>
    // MOBILE MENU TOGGLE
    const menuToggle = document.getElementById('menuToggle');
    const mobileMenu = document.getElementById('mobileMenu');
    menuToggle.addEventListener('click', () => {
        mobileMenu.classList.toggle('show');
    });

    // LANGUAGE TOGGLE
    const langToggle = document.getElementById('langToggle');
    let currentLang = 'en';

    const translations = {
        en: {
            heroTitle: "Ecomitra – Together for a Greener Tomorrow",
            heroSub: "An interactive, gamified platform for students to learn sustainability in a fun way.",
            loginBtn: "Login",
            exploreBtn: "Explore Games",
            featTitle: "Our Features",
            feat1Title: "Login / Sign Up", feat1Desc: "Secure access with personalized dashboard tracking your progress and achievements.",
            feat2Title: "Dashboard", feat2Desc: "Track eco-points, completed challenges, and compare progress with classmates.",
            feat3Title: "Interactive Games", feat3Desc: "Learn waste segregation and recycling through fun drag & drop games.",
            feat4Title: "Fun Quizzes", feat4Desc: "Challenge yourself with questions about climate change and sustainability.",
            whyTitle: "Why Choose Ecomitra?",
            why1: "Environmental education in India is mostly textbook-based",
            why2: "Students need real-world applications and hands-on learning",
            why3: "Experiential learning bridging theory and action",
            why4: "Small steps leading to big impact on communities",
            ctaTitle: "Join the Movement!", ctaSub: "Play, Learn, and Act for the planet with Ecomitra",
            ctaDesc: "Together, let's build a sustainable future — one game, one quiz, one habit at a time.",
            playBtn: "Start Playing", learnBtn: "Learn More",
            footer: "Made with ❤️ by Team teamhactrix (SIH 2025)"
        },
        hi: {
            heroTitle: "इकोमित्र – हरित कल के लिए साथ",
            heroSub: "छात्रों के लिए एक इंटरैक्टिव, गेमीफाइड प्लेटफॉर्म जो मज़ेदार तरीके से स्थिरता सिखाता है।",
            loginBtn: "लॉगिन",
            exploreBtn: "गेम्स देखें",
            featTitle: "हमारी सुविधाएं",
            feat1Title: "लॉगिन / साइन अप", feat1Desc: "व्यक्तिगत डैशबोर्ड के साथ सुरक्षित पहुंच जो आपकी प्रगति को ट्रैक करता है।",
            feat2Title: "डैशबोर्ड", feat2Desc: "इको-पॉइंट्स, पूरी चुनौतियों को ट्रैक करें और सहपाठियों से तुलना करें।",
            feat3Title: "इंटरैक्टिव गेम्स", feat3Desc: "मज़ेदार ड्रैग एंड ड्रॉप गेम्स के माध्यम से कचरा अलगाव और रीसाइक्लिंग सीखें।",
            feat4Title: "मज़ेदार क्विज़", feat4Desc: "जलवायु परिवर्तन और स्थिरता के बारे में सवालों से खुद को चुनौती दें।",
            whyTitle: "इकोमित्र क्यों चुनें?",
            why1: "भारत में पर्यावरण शिक्षा ज्यादातर किताबी है",
            why2: "छात्रों को वास्तविक दुनिया के अनुप्रयोग चाहिए",
            why3: "सिद्धांत और कार्य के बीच सेतु का काम करने वाली शिक्षा",
            why4: "छोटे कदम समुदायों पर बड़ा प्रभाव डालते हैं",
            ctaTitle: "आंदोलन में शामिल हों!", ctaSub: "इकोमित्र के साथ खेलें, सीखें और ग्रह के लिए कार्य करें",
            ctaDesc: "आइए मिलकर एक स्थायी भविष्य बनाएं — एक खेल, एक क्विज़, एक आदत के साथ।",
            playBtn: "खेलना शुरू करें", learnBtn: "और जानें",
            footer: "टीम teamhactrix (SIH 2025) द्वारा ❤️ के साथ बनाया गया"
        }
    };

    langToggle.addEventListener('click', () => {
        currentLang = currentLang === 'en' ? 'hi' : 'en';
        const t = translations[currentLang];
        document.getElementById('heroTitle').textContent = t.heroTitle;
        document.getElementById('heroSub').textContent = t.heroSub;
        document.getElementById('loginBtn').textContent = t.loginBtn;
        document.getElementById('exploreBtn').textContent = t.exploreBtn;
        document.getElementById('featTitle').textContent = t.featTitle;
        document.getElementById('feat1Title').textContent = t.feat1Title;
        document.getElementById('feat1Desc').textContent = t.feat1Desc;
        document.getElementById('feat2Title').textContent = t.feat2Title;
        document.getElementById('feat2Desc').textContent = t.feat2Desc;
        document.getElementById('feat3Title').textContent = t.feat3Title;
        document.getElementById('feat3Desc').textContent = t.feat3Desc;
        document.getElementById('feat4Title').textContent = t.feat4Title;
        document.getElementById('feat4Desc').textContent = t.feat4Desc;
        document.getElementById('whyTitle').textContent = t.whyTitle;
        document.getElementById('why1').textContent = t.why1;
        document.getElementById('why2').textContent = t.why2;
        document.getElementById('why3').textContent = t.why3;
        document.getElementById('why4').textContent = t.why4;
        document.getElementById('ctaTitle').textContent = t.ctaTitle;
        document.getElementById('ctaSub').textContent = t.ctaSub;
        document.getElementById('ctaDesc').textContent = t.ctaDesc;
        document.getElementById('playBtn').textContent = t.playBtn;
        document.getElementById('learnBtn').textContent = t.learnBtn;
        document.getElementById('footer').textContent = t.footer;
        langToggle.textContent = currentLang === 'en' ? 'हिं' : 'EN';
    });
</script>
</body>
</html>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Ecomitra</title>
    <style>
        /* ========== BASE STYLES ========== */
        body {
            margin: 0;
            font-family: system-ui, Arial, sans-serif;
            background: linear-gradient(to bottom right, #f0fdf4, #eff6ff);
            color: #213547;
        }
        a { text-decoration: none; }
        button { cursor: pointer; }

        /* ========== NAVBAR ========== */
        nav {
            background: #fff;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            position: sticky; top:0; z-index:50;
        }
        nav .container {
            max-width: 1100px; margin:0 auto; padding:0 16px;
            display:flex; justify-content:space-between; align-items:center;
            height:64px;
        }
        nav .logo { display:flex; align-items:center; font-weight:bold; font-size:20px; color:#166534; }
        nav .menu { display:flex; gap:20px; }
        nav .menu a { color:#374151; font-size:14px; font-weight:500; }
        nav .menu a:hover { color:#16a34a; }
        nav .lang-btn {
            background:#dcfce7; color:#166534; border:none;
            padding:4px 12px; border-radius:20px; font-size:14px; margin-right:8px;
        }
        nav .mobile-toggle { display:none; background:none; border:none; font-size:22px; }
        .mobile-menu {
            display:none; background:#fff; border-top:1px solid #e5e7eb; padding:12px;
        }
        .mobile-menu a { display:block; padding:8px 0; color:#374151; }

        /* Responsive */
        @media(max-width:768px){
            nav .menu { display:none; }
            nav .mobile-toggle { display:block; }
            .mobile-menu.show { display:block; }
        }

        /* ========== HERO ========== */
        .hero {
            position:relative; text-align:center; padding:80px 20px;
            background: linear-gradient(to right, #22c55e, #3b82f6);
            color:white;
        }
        .hero h1 { font-size:40px; margin-bottom:20px; }
        .hero p { font-size:20px; margin-bottom:24px; }
        .hero .actions button {
            margin:8px; padding:12px 24px; border-radius:30px;
            font-weight:600; border:none; font-size:16px;
            box-shadow:0 4px 8px rgba(0,0,0,0.2);
        }
        .btn-white { background:#fff; color:#16a34a; }
        .btn-green { background:#16a34a; color:#fff; }

        /* ========== FEATURES ========== */
        .features { padding:60px 20px; text-align:center; }
        .features h2 { font-size:28px; margin-bottom:40px; }
        .grid { display:grid; gap:20px; grid-template-columns:repeat(auto-fit, minmax(280px,1fr)); }
        .card {
            background:#fff; border-radius:12px; padding:20px;
            box-shadow:0 2px 6px rgba(0,0,0,0.1); text-align:left;
            border-left:4px solid #3b82f6;
        }
        .card h3 { margin:12px 0; font-size:18px; }
        .card p { color:#4b5563; }

        /* ========== WHY SECTION ========== */
        .why { background:linear-gradient(to right,#dcfce7,#dbeafe); padding:60px 20px; }
        .why h2 { text-align:center; font-size:28px; margin-bottom:40px; }
        .why .point { display:flex; align-items:center; margin-bottom:20px; gap:12px; }
        .why .point-icon {
            width:40px; height:40px; border-radius:50%; display:flex;
            align-items:center; justify-content:center;
        }

        /* ========== CTA SECTION ========== */
        .cta { background:linear-gradient(to right,#16a34a,#2563eb); padding:60px 20px; text-align:center; color:#fff; }
        .cta h2 { font-size:28px; margin-bottom:20px; }
        .cta button {
            margin:8px; padding:12px 24px; border-radius:30px; font-weight:600; font-size:16px;
            border:none;
        }
        .cta .btn-white { color:#16a34a; }
        .cta .btn-outline { background:#22c55e; border:2px solid #fff; }

        /* ========== FOOTER ========== */
        footer { background:#1f2937; color:white; padding:20px; text-align:center; }
    </style>
</head>
<body>

<!-- NAV -->
<nav>
    <div class="container">
        <div class="logo">🌱 Ecomitra</div>
        <div class="menu">
            <a href="#">Home</a>
            <a href="#">Login</a>
            <a href="#">Dashboard</a>
            <a href="#">Game</a>
            <a href="#">Quizzes</a>
            <a href="#">About</a>
        </div>
        <div>
            <button class="lang-btn" id="langToggle">हिं</button>
            <button class="mobile-toggle" id="menuToggle">☰</button>
        </div>
    </div>
    <div class="mobile-menu" id="mobileMenu">
        <a href="#">Home</a>
        <a href="#">Login</a>
        <a href="#">Dashboard</a>
        <a href="#">Game</a>
        <a href="#">Quizzes</a>
        <a href="#">About</a>
    </div>
</nav>

<!-- HERO -->
<section class="hero">
    <h1 id="heroTitle">Ecomitra – Together for a Greener Tomorrow</h1>
    <p id="heroSub">An interactive, gamified platform for students to learn sustainability in a fun way.</p>
    <div class="actions">
        <button class="btn-white" id="loginBtn">Login</button>
        <button class="btn-green" id="exploreBtn">Explore Games</button>
    </div>
</section>

<!-- FEATURES -->
<section class="features">
    <h2 id="featTitle">Our Features</h2>
    <div class="grid">
        <div class="card">
            <h3 id="feat1Title">Login / Sign Up</h3>
            <p id="feat1Desc">Secure access with personalized dashboard tracking your progress and achievements.</p>
        </div>
        <div class="card">
            <h3 id="feat2Title">Dashboard</h3>
            <p id="feat2Desc">Track eco-points, completed challenges, and compare progress with classmates.</p>
        </div>
        <div class="card">
            <h3 id="feat3Title">Interactive Games</h3>
            <p id="feat3Desc">Learn waste segregation and recycling through fun drag & drop games.</p>
        </div>
        <div class="card">
            <h3 id="feat4Title">Fun Quizzes</h3>
            <p id="feat4Desc">Challenge yourself with questions about climate change and sustainability.</p>
        </div>
    </div>
</section>

<!-- WHY -->
<section class="why">
    <h2 id="whyTitle">Why Choose Ecomitra?</h2>
    <div class="point"><div class="point-icon" style="background:#fecaca;">📘</div><p id="why1">Environmental education in India is mostly textbook-based</p></div>
    <div class="point"><div class="point-icon" style="background:#bfdbfe;">🎯</div><p id="why2">Students need real-world applications and hands-on learning</p></div>
    <div class="point"><div class="point-icon" style="background:#bbf7d0;">🏆</div><p id="why3">Experiential learning bridging theory and action</p></div>
    <div class="point"><div class="point-icon" style="background:#e9d5ff;">👥</div><p id="why4">Small steps leading to big impact on communities</p></div>
</section>

<!-- CTA -->
<section class="cta">
    <h2 id="ctaTitle">Join the Movement!</h2>
    <p id="ctaSub">Play, Learn, and Act for the planet with Ecomitra</p>
    <p id="ctaDesc">Together, let's build a sustainable future — one game, one quiz, one habit at a time.</p>
    <button class="btn-white" id="playBtn">Start Playing</button>
    <button class="btn-outline" id="learnBtn">Learn More</button>
</section>

<!-- FOOTER -->
<footer>
    <p id="footer">Made with ❤️ by Team teamhactrix (SIH 2025)</p>
</footer>

<!-- JS -->
<script>
    // MOBILE MENU TOGGLE
    const menuToggle = document.getElementById('menuToggle');
    const mobileMenu = document.getElementById('mobileMenu');
    menuToggle.addEventListener('click', () => {
        mobileMenu.classList.toggle('show');
    });

    // LANGUAGE TOGGLE
    const langToggle = document.getElementById('langToggle');
    let currentLang = 'en';

    const translations = {
        en: {
            heroTitle: "Ecomitra – Together for a Greener Tomorrow",
            heroSub: "An interactive, gamified platform for students to learn sustainability in a fun way.",
            loginBtn: "Login",
            exploreBtn: "Explore Games",
            featTitle: "Our Features",
            feat1Title: "Login / Sign Up", feat1Desc: "Secure access with personalized dashboard tracking your progress and achievements.",
            feat2Title: "Dashboard", feat2Desc: "Track eco-points, completed challenges, and compare progress with classmates.",
            feat3Title: "Interactive Games", feat3Desc: "Learn waste segregation and recycling through fun drag & drop games.",
            feat4Title: "Fun Quizzes", feat4Desc: "Challenge yourself with questions about climate change and sustainability.",
            whyTitle: "Why Choose Ecomitra?",
            why1: "Environmental education in India is mostly textbook-based",
            why2: "Students need real-world applications and hands-on learning",
            why3: "Experiential learning bridging theory and action",
            why4: "Small steps leading to big impact on communities",
            ctaTitle: "Join the Movement!", ctaSub: "Play, Learn, and Act for the planet with Ecomitra",
            ctaDesc: "Together, let's build a sustainable future — one game, one quiz, one habit at a time.",
            playBtn: "Start Playing", learnBtn: "Learn More",
            footer: "Made with ❤️ by Team teamhactrix (SIH 2025)"
        },
        hi: {
            heroTitle: "इकोमित्र – हरित कल के लिए साथ",
            heroSub: "छात्रों के लिए एक इंटरैक्टिव, गेमीफाइड प्लेटफॉर्म जो मज़ेदार तरीके से स्थिरता सिखाता है।",
            loginBtn: "लॉगिन",
            exploreBtn: "गेम्स देखें",
            featTitle: "हमारी सुविधाएं",
            feat1Title: "लॉगिन / साइन अप", feat1Desc: "व्यक्तिगत डैशबोर्ड के साथ सुरक्षित पहुंच जो आपकी प्रगति को ट्रैक करता है।",
            feat2Title: "डैशबोर्ड", feat2Desc: "इको-पॉइंट्स, पूरी चुनौतियों को ट्रैक करें और सहपाठियों से तुलना करें।",
            feat3Title: "इंटरैक्टिव गेम्स", feat3Desc: "मज़ेदार ड्रैग एंड ड्रॉप गेम्स के माध्यम से कचरा अलगाव और रीसाइक्लिंग सीखें।",
            feat4Title: "मज़ेदार क्विज़", feat4Desc: "जलवायु परिवर्तन और स्थिरता के बारे में सवालों से खुद को चुनौती दें।",
            whyTitle: "इकोमित्र क्यों चुनें?",
            why1: "भारत में पर्यावरण शिक्षा ज्यादातर किताबी है",
            why2: "छात्रों को वास्तविक दुनिया के अनुप्रयोग चाहिए",
            why3: "सिद्धांत और कार्य के बीच सेतु का काम करने वाली शिक्षा",
            why4: "छोटे कदम समुदायों पर बड़ा प्रभाव डालते हैं",
            ctaTitle: "आंदोलन में शामिल हों!", ctaSub: "इकोमित्र के साथ खेलें, सीखें और ग्रह के लिए कार्य करें",
            ctaDesc: "आइए मिलकर एक स्थायी भविष्य बनाएं — एक खेल, एक क्विज़, एक आदत के साथ।",
            playBtn: "खेलना शुरू करें", learnBtn: "और जानें",
            footer: "टीम teamhactrix (SIH 2025) द्वारा ❤️ के साथ बनाया गया"
        }
    };

    langToggle.addEventListener('click', () => {
        currentLang = currentLang === 'en' ? 'hi' : 'en';
        const t = translations[currentLang];
        document.getElementById('heroTitle').textContent = t.heroTitle;
        document.getElementById('heroSub').textContent = t.heroSub;
        document.getElementById('loginBtn').textContent = t.loginBtn;
        document.getElementById('exploreBtn').textContent = t.exploreBtn;
        document.getElementById('featTitle').textContent = t.featTitle;
        document.getElementById('feat1Title').textContent = t.feat1Title;
        document.getElementById('feat1Desc').textContent = t.feat1Desc;
        document.getElementById('feat2Title').textContent = t.feat2Title;
        document.getElementById('feat2Desc').textContent = t.feat2Desc;
        document.getElementById('feat3Title').textContent = t.feat3Title;
        document.getElementById('feat3Desc').textContent = t.feat3Desc;
        document.getElementById('feat4Title').textContent = t.feat4Title;
        document.getElementById('feat4Desc').textContent = t.feat4Desc;
        document.getElementById('whyTitle').textContent = t.whyTitle;
        document.getElementById('why1').textContent = t.why1;
        document.getElementById('why2').textContent = t.why2;
        document.getElementById('why3').textContent = t.why3;
        document.getElementById('why4').textContent = t.why4;
        document.getElementById('ctaTitle').textContent = t.ctaTitle;
        document.getElementById('ctaSub').textContent = t.ctaSub;
        document.getElementById('ctaDesc').textContent = t.ctaDesc;
        document.getElementById('playBtn').textContent = t.playBtn;
        document.getElementById('learnBtn').textContent = t.learnBtn;
        document.getElementById('footer').textContent = t.footer;
        langToggle.textContent = currentLang === 'en' ? 'हिं' : 'EN';
    });
</script>
</body>
</html>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Ecomitra</title>
    <style>
        /* ========== BASE STYLES ========== */
        body {
            margin: 0;
            font-family: system-ui, Arial, sans-serif;
            background: linear-gradient(to bottom right, #f0fdf4, #eff6ff);
            color: #213547;
        }
        a { text-decoration: none; }
        button { cursor: pointer; }

        /* ========== NAVBAR ========== */
        nav {
            background: #fff;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            position: sticky; top:0; z-index:50;
        }
        nav .container {
            max-width: 1100px; margin:0 auto; padding:0 16px;
            display:flex; justify-content:space-between; align-items:center;
            height:64px;
        }
        nav .logo { display:flex; align-items:center; font-weight:bold; font-size:20px; color:#166534; }
        nav .menu { display:flex; gap:20px; }
        nav .menu a { color:#374151; font-size:14px; font-weight:500; }
        nav .menu a:hover { color:#16a34a; }
        nav .lang-btn {
            background:#dcfce7; color:#166534; border:none;
            padding:4px 12px; border-radius:20px; font-size:14px; margin-right:8px;
        }
        nav .mobile-toggle { display:none; background:none; border:none; font-size:22px; }
        .mobile-menu {
            display:none; background:#fff; border-top:1px solid #e5e7eb; padding:12px;
        }
        .mobile-menu a { display:block; padding:8px 0; color:#374151; }

        /* Responsive */
        @media(max-width:768px){
            nav .menu { display:none; }
            nav .mobile-toggle { display:block; }
            .mobile-menu.show { display:block; }
        }

        /* ========== HERO ========== */
        .hero {
            position:relative; text-align:center; padding:80px 20px;
            background: linear-gradient(to right, #22c55e, #3b82f6);
            color:white;
        }
        .hero h1 { font-size:40px; margin-bottom:20px; }
        .hero p { font-size:20px; margin-bottom:24px; }
        .hero .actions button {
            margin:8px; padding:12px 24px; border-radius:30px;
            font-weight:600; border:none; font-size:16px;
            box-shadow:0 4px 8px rgba(0,0,0,0.2);
        }
        .btn-white { background:#fff; color:#16a34a; }
        .btn-green { background:#16a34a; color:#fff; }

        /* ========== FEATURES ========== */
        .features { padding:60px 20px; text-align:center; }
        .features h2 { font-size:28px; margin-bottom:40px; }
        .grid { display:grid; gap:20px; grid-template-columns:repeat(auto-fit, minmax(280px,1fr)); }
        .card {
            background:#fff; border-radius:12px; padding:20px;
            box-shadow:0 2px 6px rgba(0,0,0,0.1); text-align:left;
            border-left:4px solid #3b82f6;
        }
        .card h3 { margin:12px 0; font-size:18px; }
        .card p { color:#4b5563; }

        /* ========== WHY SECTION ========== */
        .why { background:linear-gradient(to right,#dcfce7,#dbeafe); padding:60px 20px; }
        .why h2 { text-align:center; font-size:28px; margin-bottom:40px; }
        .why .point { display:flex; align-items:center; margin-bottom:20px; gap:12px; }
        .why .point-icon {
            width:40px; height:40px; border-radius:50%; display:flex;
            align-items:center; justify-content:center;
        }

        /* ========== CTA SECTION ========== */
        .cta { background:linear-gradient(to right,#16a34a,#2563eb); padding:60px 20px; text-align:center; color:#fff; }
        .cta h2 { font-size:28px; margin-bottom:20px; }
        .cta button {
            margin:8px; padding:12px 24px; border-radius:30px; font-weight:600; font-size:16px;
            border:none;
        }
        .cta .btn-white { color:#16a34a; }
        .cta .btn-outline { background:#22c55e; border:2px solid #fff; }

        /* ========== FOOTER ========== */
        footer { background:#1f2937; color:white; padding:20px; text-align:center; }
    </style>
</head>
<body>

<!-- NAV -->
<nav>
    <div class="container">
        <div class="logo">🌱 Ecomitra</div>
        <div class="menu">
            <a href="#">Home</a>
            <a href="#">Login</a>
            <a href="#">Dashboard</a>
            <a href="#">Game</a>
            <a href="#">Quizzes</a>
            <a href="#">About</a>
        </div>
        <div>
            <button class="lang-btn" id="langToggle">हिं</button>
            <button class="mobile-toggle" id="menuToggle">☰</button>
        </div>
    </div>
    <div class="mobile-menu" id="mobileMenu">
        <a href="#">Home</a>
        <a href="#">Login</a>
        <a href="#">Dashboard</a>
        <a href="#">Game</a>
        <a href="#">Quizzes</a>
        <a href="#">About</a>
    </div>
</nav>

<!-- HERO -->
<section class="hero">
    <h1 id="heroTitle">Ecomitra – Together for a Greener Tomorrow</h1>
    <p id="heroSub">An interactive, gamified platform for students to learn sustainability in a fun way.</p>
    <div class="actions">
        <button class="btn-white" id="loginBtn">Login</button>
        <button class="btn-green" id="exploreBtn">Explore Games</button>
    </div>
</section>

<!-- FEATURES -->
<section class="features">
    <h2 id="featTitle">Our Features</h2>
    <div class="grid">
        <div class="card">
            <h3 id="feat1Title">Login / Sign Up</h3>
            <p id="feat1Desc">Secure access with personalized dashboard tracking your progress and achievements.</p>
        </div>
        <div class="card">
            <h3 id="feat2Title">Dashboard</h3>
            <p id="feat2Desc">Track eco-points, completed challenges, and compare progress with classmates.</p>
        </div>
        <div class="card">
            <h3 id="feat3Title">Interactive Games</h3>
            <p id="feat3Desc">Learn waste segregation and recycling through fun drag & drop games.</p>
        </div>
        <div class="card">
            <h3 id="feat4Title">Fun Quizzes</h3>
            <p id="feat4Desc">Challenge yourself with questions about climate change and sustainability.</p>
        </div>
    </div>
</section>

<!-- WHY -->
<section class="why">
    <h2 id="whyTitle">Why Choose Ecomitra?</h2>
    <div class="point"><div class="point-icon" style="background:#fecaca;">📘</div><p id="why1">Environmental education in India is mostly textbook-based</p></div>
    <div class="point"><div class="point-icon" style="background:#bfdbfe;">🎯</div><p id="why2">Students need real-world applications and hands-on learning</p></div>
    <div class="point"><div class="point-icon" style="background:#bbf7d0;">🏆</div><p id="why3">Experiential learning bridging theory and action</p></div>
    <div class="point"><div class="point-icon" style="background:#e9d5ff;">👥</div><p id="why4">Small steps leading to big impact on communities</p></div>
</section>

<!-- CTA -->
<section class="cta">
    <h2 id="ctaTitle">Join the Movement!</h2>
    <p id="ctaSub">Play, Learn, and Act for the planet with Ecomitra</p>
    <p id="ctaDesc">Together, let's build a sustainable future — one game, one quiz, one habit at a time.</p>
    <button class="btn-white" id="playBtn">Start Playing</button>
    <button class="btn-outline" id="learnBtn">Learn More</button>
</section>

<!-- FOOTER -->
<footer>
    <p id="footer">Made with ❤️ by Team teamhactrix (SIH 2025)</p>
</footer>

<!-- JS -->
<script>
    // MOBILE MENU TOGGLE
    const menuToggle = document.getElementById('menuToggle');
    const mobileMenu = document.getElementById('mobileMenu');
    menuToggle.addEventListener('click', () => {
        mobileMenu.classList.toggle('show');
    });

    // LANGUAGE TOGGLE
    const langToggle = document.getElementById('langToggle');
    let currentLang = 'en';

    const translations = {
        en: {
            heroTitle: "Ecomitra – Together for a Greener Tomorrow",
            heroSub: "An interactive, gamified platform for students to learn sustainability in a fun way.",
            loginBtn: "Login",
            exploreBtn: "Explore Games",
            featTitle: "Our Features",
            feat1Title: "Login / Sign Up", feat1Desc: "Secure access with personalized dashboard tracking your progress and achievements.",
            feat2Title: "Dashboard", feat2Desc: "Track eco-points, completed challenges, and compare progress with classmates.",
            feat3Title: "Interactive Games", feat3Desc: "Learn waste segregation and recycling through fun drag & drop games.",
            feat4Title: "Fun Quizzes", feat4Desc: "Challenge yourself with questions about climate change and sustainability.",
            whyTitle: "Why Choose Ecomitra?",
            why1: "Environmental education in India is mostly textbook-based",
            why2: "Students need real-world applications and hands-on learning",
            why3: "Experiential learning bridging theory and action",
            why4: "Small steps leading to big impact on communities",
            ctaTitle: "Join the Movement!", ctaSub: "Play, Learn, and Act for the planet with Ecomitra",
            ctaDesc: "Together, let's build a sustainable future — one game, one quiz, one habit at a time.",
            playBtn: "Start Playing", learnBtn: "Learn More",
            footer: "Made with ❤️ by Team teamhactrix (SIH 2025)"
        },
        hi: {
            heroTitle: "इकोमित्र – हरित कल के लिए साथ",
            heroSub: "छात्रों के लिए एक इंटरैक्टिव, गेमीफाइड प्लेटफॉर्म जो मज़ेदार तरीके से स्थिरता सिखाता है।",
            loginBtn: "लॉगिन",
            exploreBtn: "गेम्स देखें",
            featTitle: "हमारी सुविधाएं",
            feat1Title: "लॉगिन / साइन अप", feat1Desc: "व्यक्तिगत डैशबोर्ड के साथ सुरक्षित पहुंच जो आपकी प्रगति को ट्रैक करता है।",
            feat2Title: "डैशबोर्ड", feat2Desc: "इको-पॉइंट्स, पूरी चुनौतियों को ट्रैक करें और सहपाठियों से तुलना करें।",
            feat3Title: "इंटरैक्टिव गेम्स", feat3Desc: "मज़ेदार ड्रैग एंड ड्रॉप गेम्स के माध्यम से कचरा अलगाव और रीसाइक्लिंग सीखें।",
            feat4Title: "मज़ेदार क्विज़", feat4Desc: "जलवायु परिवर्तन और स्थिरता के बारे में सवालों से खुद को चुनौती दें।",
            whyTitle: "इकोमित्र क्यों चुनें?",
            why1: "भारत में पर्यावरण शिक्षा ज्यादातर किताबी है",
            why2: "छात्रों को वास्तविक दुनिया के अनुप्रयोग चाहिए",
            why3: "सिद्धांत और कार्य के बीच सेतु का काम करने वाली शिक्षा",
            why4: "छोटे कदम समुदायों पर बड़ा प्रभाव डालते हैं",
            ctaTitle: "आंदोलन में शामिल हों!", ctaSub: "इकोमित्र के साथ खेलें, सीखें और ग्रह के लिए कार्य करें",
            ctaDesc: "आइए मिलकर एक स्थायी भविष्य बनाएं — एक खेल, एक क्विज़, एक आदत के साथ।",
            playBtn: "खेलना शुरू करें", learnBtn: "और जानें",
            footer: "टीम teamhactrix (SIH 2025) द्वारा ❤️ के साथ बनाया गया"
        }
    };

    langToggle.addEventListener('click', () => {
        currentLang = currentLang === 'en' ? 'hi' : 'en';
        const t = translations[currentLang];
        document.getElementById('heroTitle').textContent = t.heroTitle;
        document.getElementById('heroSub').textContent = t.heroSub;
        document.getElementById('loginBtn').textContent = t.loginBtn;
        document.getElementById('exploreBtn').textContent = t.exploreBtn;
        document.getElementById('featTitle').textContent = t.featTitle;
        document.getElementById('feat1Title').textContent = t.feat1Title;
        document.getElementById('feat1Desc').textContent = t.feat1Desc;
        document.getElementById('feat2Title').textContent = t.feat2Title;
        document.getElementById('feat2Desc').textContent = t.feat2Desc;
        document.getElementById('feat3Title').textContent = t.feat3Title;
        document.getElementById('feat3Desc').textContent = t.feat3Desc;
        document.getElementById('feat4Title').textContent = t.feat4Title;
        document.getElementById('feat4Desc').textContent = t.feat4Desc;
        document.getElementById('whyTitle').textContent = t.whyTitle;
        document.getElementById('why1').textContent = t.why1;
        document.getElementById('why2').textContent = t.why2;
        document.getElementById('why3').textContent = t.why3;
        document.getElementById('why4').textContent = t.why4;
        document.getElementById('ctaTitle').textContent = t.ctaTitle;
        document.getElementById('ctaSub').textContent = t.ctaSub;
        document.getElementById('ctaDesc').textContent = t.ctaDesc;
        document.getElementById('playBtn').textContent = t.playBtn;
        document.getElementById('learnBtn').textContent = t.learnBtn;
        document.getElementById('footer').textContent = t.footer;
        langToggle.textContent = currentLang === 'en' ? 'हिं' : 'EN';
    });
</script>
</body>
</html>
