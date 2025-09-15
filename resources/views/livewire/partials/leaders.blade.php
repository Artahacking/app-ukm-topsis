<div id="leaders" class="container-fluid py-5 bg-light">
    <div class="container py-5">
        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Pembina & Pengurus</h6>
            <h1 class="display-4">Kenali Para Pemimpin UKM</h1>
        </div>

        <div class="row g-4">
            @foreach ($pengurus as $leader)
                <div class="col-md-6 col-lg-4">
                    <div class="card border-0 shadow-sm h-100">
                        <img src="{{ asset('storage/' . $leader->gambar) }}" class="card-img-top"
                            alt="{{ $leader->nama }}">
                        <div class="card-body text-center">
                            <h5 class="card-title">{{ $leader->nama }}</h5>
                            <p class="card-text text-muted">{{ $leader->jabatan }}</p>
                        </div>
                        <div class="card-footer bg-white text-center pb-4">
                            <a href="#" class="text-primary mx-2"><i class="fab fa-twitter"></i></a>
                            <a href="#" class="text-primary mx-2"><i class="fab fa-facebook-f"></i></a>
                            <a href="#" class="text-primary mx-2"><i class="fab fa-linkedin-in"></i></a>
                        </div>
                    </div>
                </div>
            @endforeach
        </div>
    </div>
</div>
