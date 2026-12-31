export default {
  async fetch(request) {
    const html = `<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SS SUKUMAR | Digital Services & Online Solutions</title>
<meta name="description" content="SS SUKUMAR Digital Services and Online Application Portal.">
<meta name="keywords" content="SUKUMAR, Digital Services, Online Solutions, Online Services India">
<style>
body{margin:0;background:#080808;color:white;font-family:Arial;text-align:center}
header{padding:35px 15px;background:#151515}
h1{color:#00e5a0}
main{padding:25px}
.card{background:#191919;padding:20px;margin:15px auto;border-radius:12px;max-width:500px}
footer{padding:25px;color:#aaa}
</style>
</head>
<body>
<header>
<h1>SS SUKUMAR</h1>
<p>Digital Services & Online Solutions</p>
</header>
<main>
<h2>Welcome to Our Online Portal</h2>
<div class="card"><h3>Online Services</h3><p>Digital Application & Online Assistance</p></div>
<div class="card"><h3>Certificate Services</h3><p>Online Form Filling & Application Support</p></div>
<div class="card"><h3>Contact Us</h3><p>Get Online Service Assistance</p></div>
</main>
<footer>© 2026 SS SUKUMAR. All Rights Reserved.</footer>
</body>
</html>`;

    return new Response(html, {
      headers: {"content-type": "text/html;charset=UTF-8"}
    });
  }
};
