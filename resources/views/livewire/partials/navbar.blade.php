<div class="container-fluid p-0">
    <nav class="navbar navbar-expand-lg bg-white navbar-light py-3 py-lg-0 px-lg-5">
        <a href="/" class="navbar-brand ml-lg-3 d-flex align-items-center">
            <img src="{{ asset('assets/img/unimal.png') }}" alt="Logo UNIMAL" style="height: 40px; width: auto;" class="mr-2">
            <h1 class="m-0 text-uppercase text-success">UKM UNIMAL</h1>
        </a>
        <button type="button" class="navbar-toggler" data-toggle="collapse" data-target="#navbarCollapse">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-between px-lg-3" id="navbarCollapse">
            <div class="navbar-nav mx-auto py-0">
                <a href="/" class="nav-item nav-link active">Beranda</a>
                <a href="#about" class="nav-item nav-link">Tentang</a>
                <a href="#ukm-list" class="nav-item nav-link">Daftar UKM</a>
                <a href="#leaders" class="nav-item nav-link">Pengurus</a>
            </div>
            <a href="{{ url('/login') }}" class="btn btn-success py-2 px-4 d-none d-lg-block">Login</a>
        </div>
    </nav>
</div>
