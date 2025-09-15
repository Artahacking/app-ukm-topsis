{{-- hanya 1 elemen root! --}}
<div>
    <div id="ukm-list" class="container-fluid px-0 py-5">
        <div class="row mx-0 justify-content-center pt-5">
            <div class="col-lg-6">
                <div class="section-title text-center position-relative mb-4">
                    <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">
                        Unit Kegiatan Mahasiswa
                    </h6>
                    <h1 class="display-4">Temukan UKM Sesuai Minatmu</h1>
                </div>
            </div>
        </div>

        <div class="owl-carousel courses-carousel">
            @foreach ($ukms as $ukm)
                <div class="courses-item position-relative">
                    <img class="img-fluid"
                        src="{{ asset('storage/' . $ukm->gambar) }}"
                        alt="{{ $ukm->nama_ukm }}">

                    <div class="courses-text">
                        <h4 class="text-center text-white px-3">{{ $ukm->nama_ukm }}</h4>

                        <div class="w-100 bg-white text-center p-4">
                            <button type="button"
                                    class="btn btn-primary btn-detail"
                                    data-bs-toggle="modal"
                                    data-bs-target="#ukmDetailModal"
                                    data-nama="{{ $ukm->nama_ukm }}"
                                    data-deskripsi="{{ $ukm->deskripsi }}"
                                    data-gambar="{{ asset('storage/' . $ukm->gambar) }}">
                                Lihat Detail
                            </button>
                        </div>
                    </div>
                </div>
            @endforeach
        </div>
    </div>

    {{-- MODAL (masih dalam 1 root) --}}
    <div class="modal fade" id="ukmDetailModal" tabindex="-1"
        aria-labelledby="ukmDetailModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="ukmDetailModalLabel"></h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"
                            aria-label="Close"></button>
                </div>

                <div class="modal-body">
                    <img id="ukmDetailImg" class="img-fluid mb-3 w-100 rounded" alt="">
                    <p id="ukmDetailDesc" class="mb-0"></p>
                </div>
            </div>
        </div>
    </div>

    {{-- SCRIPT --}}
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const detailModal = document.getElementById('ukmDetailModal');

            detailModal.addEventListener('show.bs.modal', (event) => {
                const btn  = event.relatedTarget;
                const nama = btn.getAttribute('data-nama');
                const desk = btn.getAttribute('data-deskripsi');
                const img  = btn.getAttribute('data-gambar');

                detailModal.querySelector('#ukmDetailModalLabel').textContent = nama;

                // Ganti baris baru (\n) jadi <br>
                detailModal.querySelector('#ukmDetailDesc').innerHTML = desk.replace(/\n/g, "<br>");

                const imgElem = detailModal.querySelector('#ukmDetailImg');
                imgElem.src = img;
                imgElem.alt = nama;
            });
        });
    </script>
</div>
