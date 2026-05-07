<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="About.aspx.cs"
    Inherits="WebApplication1.About"
    MasterPageFile="~/Master.master" %>

<asp:Content ID="AboutContent" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        .about-hero {
            background:linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)),
                        url('images/aboutus.jpeg') center/cover no-repeat;
            padding:140px 20px;
            color:white;
            text-align:center;
            border-radius:10px;
        }

        .about-hero h1 {
            font-size:50px;
            font-family:'Playfair Display', serif;
            margin:0;
        }

        .about-container {
            max-width:1100px;
            margin:50px auto;
            padding:20px;
            font-family:'Montserrat', sans-serif;
        }

        .about-section {
            margin-bottom:50px;
        }

        .about-section h2 {
            font-size:32px;
            margin-bottom:15px;
            font-weight:700;
        }

        .about-section p {
            font-size:18px;
            line-height:1.8;
            color:#333;
        }

        .why-boxes {
            display:grid;
            grid-template-columns:repeat(auto-fit, minmax(260px, 1fr));
            gap:25px;
            margin-top:20px;
        }

        .why-card {
            padding:25px;
            background:#fff;
            border-radius:12px;
            box-shadow:0 4px 14px rgba(0,0,0,0.08);
            text-align:center;
        }

        .why-card img {
             width:100%;
             height:260px;
             object-fit:cover;
             border-radius:12px;
        }

        .team-grid {
            display:grid;
            grid-template-columns:repeat(auto-fit, minmax(260px,1fr));
            gap:20px;
            margin-top:25px;
        }

        .team-card {
            background:white;
            border-radius:12px;
            text-align:center;
            padding:20px;
            box-shadow:0 4px 12px rgba(0,0,0,0.1);
        }

        .team-card img {
            width:100%;
            height:260px;
            object-fit:cover;
            border-radius:12px;
        }

        .team-card h4 {
            margin:12px 0 4px;
            font-size:20px;
            font-weight:700;
        }

        .team-card p {
            margin:0;
            color:#777;
        }
    </style>

    <!-- HERO -->
    <div class="about-hero">
        <h1>About Café Delight</h1>
        <p>Where every sip brings comfort and every bite sparks joy</p>
    </div>

    <div class="about-container">

        <!-- OUR STORY -->
        <div class="about-section">
            <h2>Our Story</h2>
            <p>
                Café Delight was founded with a simple passion — to create a cozy space
                where people can unwind, connect, and enjoy the finest handcrafted coffee.
                What started as a small dream is now a warm and welcoming café loved by many.
            </p>
            <p>
                We believe coffee is more than a drink — it's an experience.
                That’s why we carefully select premium beans, partner with trusted farmers,
                and roast with precision to achieve the perfect aroma and flavor.
            </p>
        </div>

        <!-- MISSION & VISION -->
        <div class="about-section">
            <h2>Our Mission & Vision</h2>
            <p>
                Our mission is to create a welcoming atmosphere where everyone feels like family.
                We strive to blend quality, creativity, and passion into every cup and plate we serve.
            </p>
            <p>
                Our vision is to become the most loved specialty café known for exceptional taste,
                friendly service, and unforgettable experiences.
            </p>
        </div>

        <!-- WHY CHOOSE US -->
        <div class="about-section">
            <h2>Why Choose Us?</h2>

            <div class="why-boxes">
                <div class="why-card">
                    <img src="images/premcoffee.jpg" />
                    <h3>Premium Coffee</h3>
                    <p>We use handpicked beans roasted to perfection for the richest flavors.</p>
                </div>

                <div class="why-card">
                    <img src="images/pastries.jpg" />
                    <h3>Fresh Pastries</h3>
                    <p>Our pastries are baked daily using high-quality ingredients.</p>
                </div>

                <div class="why-card">
                    <img src="images/cozy1.jpg" />
                    <h3>Cozy Ambience</h3>
                    <p>Relax, work, or unwind in our warm and inviting atmosphere.</p>
                </div>

                <div class="why-card">
                    <img src="images/staff.jpg" />
                    <h3>Friendly Staff</h3>
                    <p>Our team is dedicated to giving you the best café experience.</p>
                </div>
            </div>
        </div>

        <!-- TEAM SECTION -->
        <div class="about-section">
            <h2>Meet Our Team</h2>

            <div class="team-grid">

                <div class="team-card">
                    <img src="images/team1.jpeg" />
                    <h4>Mithilesh Vazalwar</h4>
                    <p>Head Barista</p>
                </div>

                <div class="team-card">
                    <img src="images/team2.jpg" />
                    <h4> Sanjana Patel</h4>
                    <p>Pastry Chef</p>
                </div>

                <div class="team-card">
                    <img src="images/team3.jpeg" />
                    <h4>Vikrant Batra</h4>
                    <p>Café Manager</p>
                </div>

            </div>

        </div>

    </div>

</asp:Content>
