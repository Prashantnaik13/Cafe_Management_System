<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs"
    Inherits="WebApplication1.Home"
    MasterPageFile="~/Master.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
/* ===== HERO SLIDER ===== */
.hero-slider {
    position: relative;
    height: 92vh;
    overflow: hidden;
}
.hero-slider .slide {
    position: absolute;
    inset: 0;
    background-size: cover;
    background-position: center;
    opacity: 0;
    transform: scale(1.1);
    transition: opacity 1.2s ease, transform 6s ease;
}
.hero-slider .slide.active {
    opacity: 1;
    transform: scale(1);
}
.hero-overlay {
    position: relative;
    z-index: 2;
    height: 100%;
    background: linear-gradient(rgba(25,15,10,0.65), rgba(25,15,10,0.75));
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    text-align: center;
    color: #fff;
    padding: 20px;
}
.badge {
    background:#d89b46;
    color:#2b1d17;
    padding:6px 16px;
    border-radius:999px;
    font-weight:600;
    margin-bottom:18px;
}
.hero-title {
    font-family:'Playfair Display',serif;
    font-size:60px;
    line-height:1.15;
    margin-bottom:18px;
}
.hero-sub {
    max-width:760px;
    font-size:18px;
    opacity:0.95;
    margin-bottom:30px;
}

/* ===== UNIFIED BUTTON STYLES ===== */
.btn-primary, .btn-outline {
    display:inline-block;
    text-decoration:none;
    margin:6px 8px;
    padding:14px 32px;
    border-radius:30px;
    font-weight:600;
    font-size:15px;
    letter-spacing:.4px;
    transition:.3s ease;
}
.btn-primary {
    background:#d89b46;
    color:#2b1d17;
    box-shadow:0 8px 20px rgba(216,155,70,0.4);
}
.btn-primary:hover {
    background:#f0b85a;
    transform: translateY(-3px);
}
.btn-outline {
    border:2px solid #2b1d17;
    color:#2b1d17;
    background:transparent;
}
.btn-outline:hover {
    background:#2b1d17;
    color:#fff;
    transform: translateY(-3px);
}
.btn-outline.light {
    border-color:#fff;
    color:#fff;
}
.btn-outline.light:hover {
    background:#fff;
    color:#2b1d17;
}

/* GENERAL */
.section { padding:70px 20px; }
.center { text-align:center; }
.dark { background:#2b1d17; color:#fff; }

.cards {
    max-width:1100px;
    margin:40px auto;
    display:grid;
    gap:25px;
    grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
}
.card {
    background:white;
    border-radius:12px;
    padding:15px;
    box-shadow:0 6px 18px rgba(20,20,20,0.08);
    transition:.3s ease;
}
.card:hover { transform: translateY(-6px); }
.card img {
    width:100%;
    height:160px;
    object-fit:cover;
    border-radius:10px;
}

.achievements {
    max-width:1100px;
    margin:60px auto;
    display:flex;
    gap:40px;
    flex-wrap:wrap;
}
.achievements img {
    width:100%;
    border-radius:16px;
}
.stats {
    display:flex;
    gap:20px;
    margin-top:20px;
}
.stat {
    background:#fff;
    padding:18px;
    border-radius:10px;
    min-width:120px;
    text-align:center;
}
.stat div {
    font-size:28px;
    font-weight:800;
    color:#d89b46;
}
</style>

<!-- HERO -->
<div class="hero-slider">
    <div class="slide active" style="background-image:url('images/cafeinterior.png')"></div>
    <div class="slide" style="background-image:url('images/interiorcafe.png')"></div>
    <div class="slide" style="background-image:url('images/interior.png')"></div>

    <div class="hero-overlay">
        <span class="badge">Now Open</span>
        <h1 class="hero-title">Experience the <br /> Heart of Our Cafe</h1>
        <p class="hero-sub">
            Step into a cozy atmosphere where every cup tells a story.
            Join us for unique brews and delightful treats that make every visit special.
        </p>
        <div>
            <a href="Registration.aspx" class="btn-primary">Visit</a>
            <a href="Menu.aspx" class="btn-outline light">Menu</a>
        </div>
    </div>
</div>

<!-- INTRO -->
<div class="section dark center">
    <h2>Experience the perfect blend of specialty coffee and delectable pastries</h2>
    <p style="max-width:900px;margin:15px auto;">
        At our cafe, we pride ourselves on serving the finest specialty coffee sourced from around the globe.
        Pair it with our freshly baked pastries for an unforgettable treat.
    </p>
</div>

<!-- FEATURES -->
<div class="section center">
    <h2>Discover Your Perfect Coffee Retreat</h2>
    <p>Relax and unwind in our warm, inviting atmosphere.</p>

    <div class="cards">
        <div class="card">
            <img src="images/cozy.jpg" />
            <h4>Cozy Atmosphere</h4>
            <p>Designed for comfort and relaxation.</p>
        </div>
        <div class="card">
            <img src="images/wi-fi.jpeg" />
            <h4>Free Wi-Fi</h4>
            <p>Work or browse seamlessly.</p>
        </div>
        <div class="card">
            <img src="images/pet-friendly.jpg" />
            <h4>Pet Friendly</h4>
            <p>Bring your furry friends.</p>
        </div>
    </div>

    <a href="About.aspx" class="btn-outline">Learn More</a>
</div>

<!-- ACHIEVEMENTS -->
<div class="achievements">
    <div style="flex:1;min-width:300px;">
        <h4 style="color:#d89b46;">Brewed</h4>
        <h2>Discover Our Cafe's Impressive Achievements</h2>
        <p>
            With over 10 years in business, we have served thousands of satisfied customers.
            Every day, we proudly brew and serve over 500 cups of our signature coffee.
        </p>

        <div class="stats">
            <div class="stat">
                <div>95%</div>
                <small>Customer Satisfaction</small>
            </div>
            <div class="stat">
                <div>100%</div>
                <small>Freshly Brewed Daily</small>
            </div>
        </div>

        <div style="margin-top:22px;">
            <a href="About.aspx" class="btn-primary">Learn More</a>
            <a href="Login.aspx" class="btn-outline">Sign Up</a>
        </div>
    </div>

    <div style="flex:1;min-width:300px;">
        <img src="images/cafeinterior.jpg" />
    </div>
</div>

<!-- FINAL CTA -->
<div class="section center">
    <h2>Savor Every Sip and Bite</h2>
    <p>Join us for delicious coffee and fresh pastries today!</p>
    <div style="margin-top:18px;">
        <a href="Menu.aspx" class="btn-primary">Order</a>
        <a href="Registration.aspx" class="btn-outline">Visit</a>
    </div>
</div>

<script>
    const slides = document.querySelectorAll('.hero-slider .slide');
    let index = 0;
    setInterval(() => {
        slides[index].classList.remove('active');
        index = (index + 1) % slides.length;
        slides[index].classList.add('active');
    }, 5000);
</script>

</asp:Content>
