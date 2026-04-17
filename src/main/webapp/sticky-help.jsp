<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<!-- Sticky Help Button CSS -->
<style>
    .sticky-help-btn {
        position: fixed;
        bottom: 30px;
        right: 30px;
        background: linear-gradient(135deg, #2e7d32, #4caf50);
        color: white;
        border: none;
        border-radius: 50px;
        padding: 15px 25px;
        font-weight: 600;
        font-size: 1rem;
        box-shadow: 0 4px 15px rgba(46, 125, 50, 0.3);
        cursor: pointer;
        transition: all 0.3s ease;
        z-index: 1000;
        display: flex;
        align-items: center;
        gap: 8px;
        font-family: 'Inter', sans-serif;
    }
    
    .sticky-help-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 6px 20px rgba(46, 125, 50, 0.4);
        color: white;
        text-decoration: none;
    }
    
    .sticky-help-btn:active {
        transform: translateY(-1px);
    }
    
    @media (max-width: 768px) {
        .sticky-help-btn {
            bottom: 20px;
            right: 20px;
            padding: 12px 20px;
            font-size: 0.9rem;
        }
    }
    
    .help-modal .modal-header {
        background-color: #2e7d32;
        color: white;
    }
    
    .help-modal .btn-close-white {
        filter: invert(1) grayscale(100%) brightness(200%);
    }
</style>

<!-- Sticky Help Button -->
<button class="sticky-help-btn" onclick="showHelpModal()">
    <i class="fas fa-question-circle"></i>
    Need Help?
</button>

<!-- Help Modal -->
<div class="modal fade help-modal" id="helpModal" tabindex="-1" aria-labelledby="helpModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="helpModalLabel">
                    <i class="fas fa-question-circle me-2"></i>Need Help?
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <div class="card h-100 border-success">
                            <div class="card-body text-center">
                                <h6 class="card-title text-success">
                                    <i class="fas fa-clipboard-check me-2"></i>Check Status!
                                </h6>
                                <p class="card-text">Check if your farmer registration has been approved</p>
                                <button class="btn btn-outline-success btn-sm" onclick="checkStatus()">
                                    <i class="fas fa-search me-1"></i>Check Status
                                </button>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 mb-3">
                        <div class="card h-100 border-success">
                            <div class="card-body text-center">
                                <h6 class="card-title text-success">
                                    <i class="fas fa-clipboard-check me-2"></i>Any Complaints?
                                </h6>
                                <p class="card-text">Write any issues to our admin and we will solve as soon as possile!</p>
                                <button class="btn btn-outline-success btn-sm" onclick="raiseQueries()">
                                    <i class="fas fa-search me-1"></i>Raise Queries
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row mt-3">
                    <div class="col-12">
                        <div class="card border-success">
                            <div class="card-body text-center">
                                <h6 class="card-title text-success">
                                    <i class="fas fa-info-circle me-2"></i>Quick Info
                                </h6>
                                <p class="card-text mb-2">
                                    <strong>Email:</strong> support@greencart.com<br>
                                    <strong>Phone:</strong> +91 8688653973<br>
                                    <strong>Hours:</strong> Everyday 9AM-6PM
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Sticky Help JavaScript -->
<script>
    function showHelpModal() {
        var helpModal = new bootstrap.Modal(document.getElementById('helpModal'));
        helpModal.show();
    }

    function checkStatus() {
        // Close the modal and redirect to status check page
        var helpModal = bootstrap.Modal.getInstance(document.getElementById('helpModal'));
        helpModal.hide();
        window.location.href = 'checkstatus.jsp';
    }
    
    function raiseQueries() {
        // Close the modal and redirect to raise queries page
        var helpModal = bootstrap.Modal.getInstance(document.getElementById('helpModal'));
        helpModal.hide();
        window.location.href = 'raisequeries.jsp';
    }
</script> 