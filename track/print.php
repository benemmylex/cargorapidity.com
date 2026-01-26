<?php
// Establish database connection and include functions
// Make sure the path to these files is correct
include '../db.php'; 
include '../functions.php';

// Initialize variables to avoid errors
$tracking_data = [];
$invoice_data = [];
$settings_data = [];
$error_message = '';

if (isset($_GET['num']) &&  $_GET['num'] != "") {
    $post_id = mysqli_real_escape_string($con, $_GET['num']);

    // Fetch main tracking details
    $sql_tracking = mysqli_query($con, "SELECT * FROM addtracking WHERE tracking_id = '$post_id'");
    if (mysqli_num_rows($sql_tracking) > 0) {
        $tracking_data = mysqli_fetch_assoc($sql_tracking);
    } else {
        $error_message = "Tracking information not found.";
    }

    // Fetch financial details from track_update table
    $sql_invoice = mysqli_query($con, "SELECT * FROM track_update WHERE track_num = '$post_id' ORDER BY id DESC LIMIT 1");
    if (mysqli_num_rows($sql_invoice) > 0) {
        $invoice_data = mysqli_fetch_assoc($sql_invoice);
    }

    // Fetch general site settings
    $sql_settings = mysqli_query($con, "SELECT * FROM setting ORDER BY id DESC LIMIT 1");
    if (mysqli_num_rows($sql_settings) > 0) {
        $settings_data = mysqli_fetch_assoc($sql_settings);
    }

} else {
    $error_message = "No tracking number provided.";
}

?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Invoice - <?php echo htmlspecialchars($tracking_data['tracking_id'] ?? 'N/A'); ?> - Cargo Rapidity</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f3f4f6; /* Use a light gray for non-print view */
            color: #111827;
        }
        .invoice-container {
            max-width: 8.5in;
            min-height: 11in;
            margin: auto;
            background-color: #ffffff;
            box-shadow: 0 0 15px rgba(0,0,0,0.07);
            position: relative;
            overflow: hidden;
        }
        @media print {
            body {
                background-color: #ffffff;
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }
            .no-print {
                display: none;
            }
            .invoice-container {
                box-shadow: none;
                margin: 0;
                max-width: 100%;
            }
        }
        .background-text {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%) rotate(-45deg);
            z-index: 0;
            font-size: 6rem; /* Reduced font size for better mobile fit */
            color: rgba(107, 114, 128, 0.05);
            font-weight: 800;
            pointer-events: none;
            text-transform: uppercase;
        }
         .central-stamp {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 350px;
            height: 350px;
            background-image: url('https://c8.alamy.com/comp/2GAA7EG/grunge-blue-official-round-rubber-seal-stamp-on-white-background-2GAA7EG.jpg');
            background-size: contain;
            background-repeat: no-repeat;
            opacity: 0.08;
            z-index: 0;
        }
    </style>
</head>
<body onload="window.print()">

    <div class="invoice-container p-8 sm:p-12">
        <div class="background-text">Original Copy</div>
        <div class="central-stamp"></div>
        
        <?php if ($error_message): ?>
            <div class="text-center text-red-600 font-bold p-10">
                <p><?php echo $error_message; ?></p>
            </div>
        <?php else: ?>
            <!-- Header -->
            <header class="flex justify-between items-start mb-8 z-10 relative">
                <div>
                    <div class="flex items-center space-x-2">
                        <img src="/uploads/logo.png" style="height:50px; width:100px;">
                            <!--<span class="text-xl font-extrabold text-white">Cargo Rapidity</span>-->
                        
                        <!--<svg class="h-12 w-12 text-indigo-600" viewBox="0 0 24 24" fill="currentColor" xmlns="http://www.w3.org/2000/svg"><path d="M12 2L2 7l10 5 10-5-10-5zM2 17l10 5 10-5-10-5-10 5z"/></svg>
                        <span class="text-3xl font-extrabold text-gray-900"><?php echo htmlspecialchars($settings_data['sitename'] ?? 'Cargo Rapidity'); ?></span>-->                    </div>
                    <p class="text-gray-500 mt-1"><?php echo htmlspecialchars($settings_data['site_url'] ?? 'www.webcrackcargo.com'); ?></p>
                    <p class="text-gray-500"><?php echo htmlspecialchars($settings_data['email_address'] ?? 'contact@webcrackcargo.com'); ?></p>
                </div>
                <div class="text-right">
                    <h1 class="text-4xl font-bold text-gray-800 uppercase">Invoice</h1>
                    <p class="text-gray-500">Tracking #: <span class="font-semibold text-gray-700"><?php echo htmlspecialchars($tracking_data['tracking_id'] ?? ''); ?></span></p>
                    <p class="text-gray-500">Date: <span class="font-semibold text-gray-700"><?php echo date("F d, Y"); ?></span></p>
                </div>
            </header>

            <!-- Sender/Receiver Info -->
            <section class="grid grid-cols-2 gap-8 my-10 z-10 relative">
                <div>
                    <h2 class="text-sm font-semibold uppercase text-gray-500 border-b pb-2 mb-3">Sender Details</h2>
                    <p class="font-bold text-gray-800"><?php echo htmlspecialchars($tracking_data['sender_name'] ?? ''); ?></p>
                    <p class="text-gray-600"><?php echo htmlspecialchars($tracking_data['sender_address'] ?? ''); ?></p>
                    <p class="text-gray-600"><?php echo htmlspecialchars($tracking_data['sender_email'] ?? ''); ?></p>
                    <p class="text-gray-600"><?php echo htmlspecialchars($tracking_data['sender_contact'] ?? ''); ?></p>
                </div>
                <div>
                    <h2 class="text-sm font-semibold uppercase text-gray-500 border-b pb-2 mb-3">Receiver Details</h2>
                    <p class="font-bold text-gray-800"><?php echo htmlspecialchars($tracking_data['receiver_name'] ?? ''); ?></p>
                    <p class="text-gray-600"><?php echo htmlspecialchars($tracking_data['receiver_address'] ?? ''); ?></p>
                    <p class="text-gray-600"><?php echo htmlspecialchars($tracking_data['receiver_email'] ?? ''); ?></p>
                    <p class="text-gray-600"><?php echo htmlspecialchars($tracking_data['receiver_contact'] ?? ''); ?></p>
                </div>
            </section>

            <!-- Shipment Details Table -->
            <section class="mb-10 z-10 relative">
                <h2 class="text-sm font-semibold uppercase text-gray-500 border-b pb-2 mb-3">Shipment Details</h2>
                <div class="grid grid-cols-4 gap-x-8 gap-y-2 text-sm">
                    <div class="font-semibold text-gray-600">Ship Date:</div>
                    <div class="text-gray-800"><?php echo htmlspecialchars($tracking_data['dispach_date'] ?? ''); ?></div>

                    <div class="font-semibold text-gray-600">Est. Delivery:</div>
                    <div class="text-gray-800"><?php echo htmlspecialchars($tracking_data['estimated_delivery_date'] ?? ''); ?></div>

                    <div class="font-semibold text-gray-600">Service Type:</div>
                    <div class="text-gray-800"><?php echo htmlspecialchars($tracking_data['shipment_mode'] ?? ''); ?></div>

                    <div class="font-semibold text-gray-600">Weight:</div>
                    <div class="text-gray-800"><?php echo htmlspecialchars($tracking_data['weight'] ?? ''); ?></div>
                    
                     <div class="font-semibold text-gray-600">Quantity:</div>
                    <div class="text-gray-800"><?php echo htmlspecialchars($tracking_data['quantity'] ?? ''); ?></div>

                    <div class="font-semibold text-gray-600">Payment Mode:</div>
                    <div class="text-gray-800"><?php echo htmlspecialchars($tracking_data['payment_mode'] ?? ''); ?></div>

                    <div class="font-semibold text-gray-600 col-span-4 mt-2">Description:</div>
                    <div class="text-gray-800 col-span-4"><?php echo htmlspecialchars($tracking_data['package_discription'] ?? ''); ?></div>
                </div>
            </section>

            <!-- Charges Table -->
            <section class="z-10 relative">
                 <h2 class="text-sm font-semibold uppercase text-gray-500 border-b pb-2 mb-3">Charges</h2>
                <table class="w-full text-left">
                    <thead>
                        <tr class="border-b">
                            <th class="py-2 font-semibold">Description</th>
                            <th class="py-2 font-semibold text-right">Amount</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr class="border-b">
                            <td class="py-2 text-gray-600">Subtotal</td>
                            <td class="py-2 text-gray-800 text-right"><?php echo htmlspecialchars($invoice_data['invoice_sub_total'] ?? 'N/A'); ?></td>
                        </tr>
                         <tr class="border-b">
                            <td class="py-2 text-gray-600">Discount</td>
                            <td class="py-2 text-gray-800 text-right"><?php echo htmlspecialchars($invoice_data['discount'] ?? 'N/A'); ?></td>
                        </tr>
                         <tr class="border-b">
                            <td class="py-2 text-gray-600">Tax</td>
                            <td class="py-2 text-gray-800 text-right"><?php echo htmlspecialchars($invoice_data['tax'] ?? 'N/A'); ?></td>
                        </tr>
                    </tbody>
                    <tfoot>
                        <tr class="bg-gray-100">
                            <td class="py-3 font-bold text-lg">Total Due</td>
                            <td class="py-3 font-bold text-lg text-right"><?php echo htmlspecialchars($invoice_data['invoice_total'] ?? 'N/A'); ?></td>
                        </tr>
                    </tfoot>
                </table>
            </section>

            <!-- Signature and Stamp -->
            <section class="mt-20 grid grid-cols-2 gap-8 items-end z-10 relative">
                <div>
                     <img src="https://static.vecteezy.com/system/resources/thumbnails/038/830/358/small_2x/hand-drawn-fake-autograph-sample-editable-stroke-signature-vector.jpg" alt="Signature" class="h-16 -ml-4">
                    <div class="border-t pt-2 mt-2">
                        <p class="text-sm font-semibold">Authorized Signature</p>
                        <p class="text-xs text-gray-500"><?php echo htmlspecialchars($settings_data['sitename'] ?? 'Cargo Rapidity'); ?> Management</p>
                    </div>
                </div>
                <div class="flex justify-end">
                    <img src="https://pml.com.ng/wp-content/uploads/2020/08/Stamp-duty-image.png" alt="Stamp Duty Paid" class="h-24">
                </div>
            </section>

            <!-- Footer -->
            <footer class="mt-10 pt-5 border-t text-center text-xs text-gray-500 z-10 relative">
                <p>Thank you for choosing <?php echo htmlspecialchars($settings_data['sitename'] ?? 'Cargo Rapidity'); ?>.</p>
                <p class="mt-1">For questions concerning this invoice, please contact our billing department.</p>
            </footer>
        <?php endif; ?>
    </div>

    <div class="no-print mt-8 text-center">
        <button onclick="window.print()" class="bg-indigo-600 text-white font-semibold px-6 py-3 rounded-lg hover:bg-indigo-700 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2 transition-colors">
            Print Invoice
        </button>
    </div>
</body>
</html>
