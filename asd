CHƯƠNG 1: GIỚI THIỆU INTERNET OF THINGS (10 CÂU)

1. Từ khóa định nghĩa IoT
- ITU: Cơ sở hạ tầng toàn cầu cho xã hội thông tin, liên kết vật thể vật lý và ảo qua CNTT & truyền thông.
- Gartner: Mạng lưới đối tượng vật lý chứa công nghệ nhúng, tương tác trạng thái bên trong và môi trường bên ngoài.
- IETF: Mạng lưới toàn cầu các đối tượng kết nối, định danh duy nhất, dựa trên giao thức tiêu chuẩn.
- IEEE: Mạng lưới đối tượng được nhúng cảm biến và kết nối Internet.
- EU: Cơ sở hạ tầng mạng toàn cầu liên kết đối tượng vật lý và ảo, khai thác thu thập dữ liệu & giao tiếp.
- Kevin Ashton: Dùng cảm biến kết nối thế giới vật lý với thế giới số.
- WSIS (2005): Nhúng thiết bị truyền tín hiệu di động tầm ngắn vào đồ vật → giao tiếp người–vật, vật–vật.
- Forbes: Kết nối bất kỳ thiết bị nào có công tắc bật/tắt với Internet.

2. Mốc lịch sử & Cách hoạt động
- 1990: Máy nướng bánh mì — đồ vật đầu tiên kết nối Internet.
- 1999: Kevin Ashton đề xuất thuật ngữ Internet of Things (gắn với RFID trong chuỗi cung ứng).
- 4 bước hoạt động: Thu thập dữ liệu (cảm biến) → Truyền tải dữ liệu → Xử lý & phân tích → Hành động/điều khiển.
- Đặc điểm IoT: Định danh duy nhất, kết nối liên tục (thời gian thực), tính tự động, tính tương tác, đa dạng thiết bị, tính mở rộng, thu thập & phân tích dữ liệu, an toàn & bảo mật.

3. Công nghệ nền tảng, Lợi ích & Bảo mật
- Công nghệ hỗ trợ: Cảm biến, Vi xử lý siêu nhỏ (Processing Power), Smart Power (siêu tụ điện, thu thập năng lượng), Kết nối vô tuyến (PAN: ZigBee, BLE), Điện toán đám mây & Big Data, Smartphone, AI, Công nghệ nano.
- Nền tảng phần cứng: Arduino, Raspberry Pi, Intel Galileo, ESP8266/ESP32.
- Hệ điều hành IoT: Contiki, TinyOS, Android, FreeRTOS, RIOT.
- Tiêu chí so sánh nền tảng IoT: An ninh dữ liệu, khả năng mở rộng, khả năng tích hợp phần mềm bên thứ 3.
- Ứng dụng: Nhà thông minh, giao thông/đô thị thông minh, nông nghiệp thông minh, y tế từ xa, tự động hóa công nghiệp (theo dõi năng lượng, tiết kiệm, cảnh báo hỏng hóc).
- Bảo mật & Độ tin cậy: CIA — Bí mật (mã hóa, xác thực), Toàn vẹn (chống sửa đổi), Sẵn sàng (hoạt động liên tục); rủi ro: bề mặt tấn công lớn, mật khẩu mặc định yếu, kênh truyền không an toàn; giải pháp rớt mạng: lưu đệm (buffer) rồi gửi bù.

4.
- 8 vấn đề & thách thức của IoT: Tính khả dụng (Availability), Độ tin cậy (Reliability), Tính di động (Mobility), Hiệu suất (Performance), Sự quản lý (Management), Khả năng mở rộng (Scalability), Khả năng tương tác (Interoperability), Bảo mật & Quyền riêng tư (Security & Privacy).
- So sánh nhanh BLE vs ZigBee (Slide 23): BLE có độ trễ thấp hơn (~2,5 ms vs ~20 ms), dòng đỉnh thấp hơn (~12,5 mA vs ~40 mA), topo Star; ZigBee dùng topo Mesh.
- Nền tảng đám mây IoT phổ biến: AWS IoT, Microsoft Azure IoT, Google Cloud IoT, ThingSpeak, Blynk.

CHƯƠNG 2: XỬ LÝ DỮ LIỆU CẢM BIẾN (14 CÂU)

1. Cảm biến (Sensor) & Cơ cấu chấp hành (Actuator)
- Cảm biến: Quan sát thuộc tính thực thể vật lý → chuyển thành thông tin (tín hiệu tương tự hoặc số). Đầu vào = Kích thích, đầu ra = Đáp ứng.
- Cơ cấu chấp hành: Thay đổi thuộc tính thực thể vật lý đáp ứng với thông tin nhận được; phân loại theo nguồn năng lượng tạo chuyển động (điện, thủy lực, khí nén...). Một hệ thống IoT có thể không cần cơ cấu chấp hành.
- Phân loại cảm biến: Theo nguyên lý chuyển đổi, dạng kích thích, tính năng, phạm vi sử dụng, mô hình mạch thay thế (Tích cực / Chủ động vs Thụ động).
- Cảm biến hay gặp: Quang/LDR (biến đổi ánh sáng thành điện), Tiệm cận (phát hiện sự hiện diện vật thể), LM35 (nhiệt độ → điện áp analog), HC-SR04 (siêu âm đo khoảng cách), PIR (hồng ngoại thụ động phát hiện chuyển động).

2. Đặc trưng cảm biến
- Cảm biến tốt: Độ nhạy cao với hiện tượng đo, không nhạy với hiện tượng vật lý khác, không sửa đổi hiện tượng đo trong quá trình đo.
- Hàm truyền: Quan hệ đáp ứng – kích thích (tuyến tính y = a + bx, logarit, hàm mũ).
- Độ nhạy (Sensitivity): Thay đổi tối thiểu của thông số đo gây ra thay đổi phát hiện được trong tín hiệu đầu ra.
- Độ phân giải (Resolution): Thay đổi tối thiểu trong hiện tượng mà cảm biến có thể phát hiện.
- Dải đo (Range): Khoảng giá trị tối đa và tối thiểu của hiện tượng đo được.
- Khác: Sai số & độ chính xác, độ nhanh & thời gian hồi đáp, 3 vùng giới hạn (vùng làm việc danh định – vùng không gây hư hỏng – vùng không phá hủy).

3. Khuếch đại, Lọc & Chuyển đổi ADC/DAC
- Chuỗi phần cứng: Cảm biến → Khuếch đại (Op-Amp) (nâng tín hiệu yếu μV/mV lên dải ADC) → Bộ lọc thông thấp (Low-pass Filter) (loại nhiễu tần số cao) → ADC → Vi điều khiển → DAC (số → tương tự, module mẫu: PCF8591) → Chấp hành.
- 3 bước của ADC: Lấy mẫu → Lượng tử hóa → Mã hóa.
- Định lý Nyquist: fs >= 2 * fmax (nếu fs < 2 * fmax → hiện tượng chồng phổ / Aliasing).
- Số mức lượng tử hóa (n-bit): 2^n mức (0 đến 2^n - 1):
  + 8-bit = 256 (0–255)
  + 10-bit = 1024 (0–1023)
  + 12-bit = 4096 (0–4095)

4. Quy trình 6 bước & Giải thuật xử lý dữ liệu
- Đúng thứ tự 6 bước:
  1. Thu thập dữ liệu
  2. Lọc dữ liệu (loại nhiễu, ngoại lai/outliers, dữ liệu lặp)
  3. Biến đổi dữ liệu (đổi định dạng, chuẩn hóa)
  4. Tổ chức và lưu trữ (CSDL/Cloud — dễ truy cập và tìm kiếm)
  5. Phân tích dữ liệu
  6. Trình bày kết quả
- Giải thuật tiền xử lý: Lọc nhiễu (bộ lọc trung bình, lọc Kalman), Chuẩn hóa (Normalization), Xử lý dữ liệu thiếu (nội suy).
- Giải thuật phân tích: Học máy (Decision Tree, Random Forest), Học sâu, Thống kê, Chuỗi thời gian, Xử lý tại biên.

5.
- 6 nhóm đại lượng cần đo của cảm biến: Cơ (vị trí, lực, áp suất), Nhiệt, Điện, Từ, Quang (ánh sáng), Hóa học (khí gas, độ ẩm, pH).
- Đường cong chuẩn cảm biến (Calibration curve): Đồ thị biểu diễn quan hệ giữa tín hiệu ra và đại lượng đo dùng để hiệu chuẩn cảm biến.

CHƯƠNG 3: KIẾN TRÚC MẠNG IoT & GIAO THỨC (10 CÂU)

1. IPv6, 6LoWPAN & RPL
- IPv6: Dài 128 bit (2^128 địa chỉ), header đơn giản, bảo mật tốt (IPsec); 3 loại địa chỉ: Unicast, Multicast (1–nhiều), Anycast (không có Broadcast).
- 6LoWPAN: Truyền gói IPv6 trên mạng công suất thấp IEEE 802.15.4 nhờ nén tiêu đề; 4 loại tiêu đề: (00) NO 6LoWPAN, (01) Dispatch, (10) Mesh, (11) Fragmentation.
- RPL (mạng LLN): Cấu trúc đồ thị định hướng đích không chu trình DAG / DODAG (gốc LBR); hỗ trợ đủ 3 kiểu truyền P2P, MP2P, P2MP; chọn đường tối ưu bằng Objective Function (OF / MRHOF) dựa trên Metric & Rank (độ trễ, mất gói ETX/ETT, năng lượng).

2. Ba mô hình tham chiếu IoT (thứ tự từ Lớp 1 → trên)
- Mô hình 3 lớp: 1. Thiết bị (cảm biến, chấp hành, bộ điều khiển) → 2. Mạng (Switch, Router, truyền dẫn) → 3. Ứng dụng.
- Mô hình 5 lớp: 1. Objects → 2. Object Abstraction → 3. Service Management (lập trình với đối tượng không đồng nhất không phụ thuộc phần cứng) → 4. Application → 5. Business (mô hình kinh doanh, đồ thị, lưu đồ).
- Mô hình 7 lớp (Cisco): 1. Thiết bị vật lý & bộ điều khiển → 2. Khả năng kết nối (Connectivity) (chuyển mạch, định tuyến, chuyển đổi giao thức) → 3. Điện toán biên (Edge Computing) (xử lý cận nguồn, giảm độ trễ) → 4. Tích lũy dữ liệu (Data Accumulation) (sự kiện → truy vấn) → 5. Trừu tượng hóa dữ liệu (Data Abstraction) (lập chỉ mục, ngữ nghĩa, xác thực/phân quyền) → 6. Ứng dụng (Application) → 7. Hợp tác và quy trình.
- Thành phần hệ thống IoT: Định danh (uCode, EPC, IPv6); Ngữ nghĩa (EXI chuyển XML sang XML nhị phân).

3. Bốn nhóm giao thức IoT
- Nhóm Ứng dụng:
  + CoAP: Chạy trên UDP, mô hình Request/Response theo REST (nhẹ cho thiết bị hạn chế), do IETF chuẩn hóa; 2 lớp con (nhắn tin + yêu cầu/phản hồi); 4 loại tin nhắn (CON, NON, ACK, RST); tính năng: bảo mật DTLS, tương tác HTTP, truyền theo khối.
  + MQTT: Chạy trên TCP, mô hình Publish/Subscribe; 3 thành phần: Publishers – Broker – Subscribers; 3 mức QoS (0 tối đa 1 lần, 1 ít nhất 1 lần, 2 chính xác 1 lần).
  + AMQP: Advanced Message Queuing Protocol, chạy trên TCP, định hướng hàng đợi tin nhắn tin cậy.
  + DDS: Data Distribution Service (OMG), Pub/Sub không Broker (Brokerless), M2M thời gian thực.
  + XMPP: Dựa trên XML (Jabber), nhắn tin tức thời (IM), chạy trên TCP.
- Nhóm Khám phá dịch vụ: mDNS (Multicast DNS), DNS-SD.
- Nhóm Cơ sở hạ tầng / Vật lý:
  + IEEE 802.15.4: Lớp PHY & MAC cho LR-WPAN, dùng DSSS, có bảo mật/mã hóa/xác thực, tối đa 65.535 nút; 3 dải tần & tốc độ: 868 MHz (20 kbps), 915 MHz (40 kbps), 2,4 GHz / 2400 MHz (250 kbps).
  + BLE: Băng tần 2,4 GHz, tầm ~100 m (10× BT cổ điển), độ trễ thấp hơn 15×, tiết kiệm năng lượng hơn ZigBee, công suất 0,01–10 mW, MAC = TDMA.
  + Z-Wave: Nhà thông minh (HAN), cấu trúc lưới (mesh) nối 1 trung tâm, điểm–điểm ~30 m, tốc độ 40–200 kbps, tối đa 232 nút, băng tần ~900 MHz, nhược điểm ít tương thích nhiều thiết bị.
  + EPCglobal: Lưu mã EPC trên thẻ RFID (chuỗi cung ứng).
  + LTE-A: Phiên bản 4G nâng cao theo ITU, truy cập OFDMA / SC-FDMA (Slide 61 ghi tốc độ: 1 Gbps up / 500 Mbps down).
- Nhóm ảnh hưởng khác: Giao thức bảo mật (DTLS, TLS/SSL, IPsec).

4.
- Tiêu đề (Header) IPv6: kích thước cố định 40 byte (đơn giản hơn IPv4).
- 2 hướng định tuyến trong RPL: Upward (từ node lên gốc Root) và Downward (từ Root xuống node).
- 4 bản tin điều khiển của RPL:
  + DIS (DODAG Information Solicitation): node mới yêu cầu thông tin DODAG.
  + DIO (DODAG Information Object): quảng bá cấu trúc DODAG và Rank (xây đường Upward).
  + DAO (Destination Advertisement Object): gửi thông tin đích lên gốc (xây đường Downward).
  + DAO-ACK: xác nhận đã nhận DAO.
- Mô hình 4 lớp (nguồn ITU): 1. Lớp thiết bị → 2. Lớp mạng → 3. Lớp hỗ trợ dịch vụ & ứng dụng → 4. Lớp ứng dụng.
- 6 thành phần hệ thống IoT (Al-Fuqaha): Định danh (Identification), Cảm biến (Sensing), Truyền thông (Communication), Tính toán (Computation), Dịch vụ (Services), Ngữ nghĩa (Semantics).

CHƯƠNG 4: XÂY DỰNG ỨNG DỤNG IoT — ARDUINO & ESP32 (16 CÂU)

1. Phần cứng Arduino Uno R3, Wemos D1 & ESP32
- Arduino Uno R3: Vi xử lý ATmega328P, xung 16 MHz, điện áp hoạt động 5V (điện áp vào 7–20V), dòng tiêu thụ ~30 mA, 14 chân Digital I/O (6 chân PWM: 3, 5, 6, 9, 10, 11), 6 chân Analog (A0–A5, ADC 10-bit 0–1023), Flash 32 KB, SRAM 2 KB, EEPROM 1 KB, dòng tối đa mỗi chân 30 mA, nguồn 5V tối đa 500 mA, nguồn 3,3V tối đa 50 mA. Không có sẵn Wi-Fi/Ethernet.
- Wemos D1: Tích hợp sẵn Wi-Fi, dễ thu thập & điều khiển qua Wi-Fi.
- ESP32: CPU Dual-core Xtensa LX6 (160/240 MHz), RAM 520 KB SRAM, Flash 4 MB, tích hợp Wi-Fi 802.11 b/g/n + BLE & Bluetooth Classic, 18 kênh ADC, 2 kênh DAC tích hợp, giao tiếp SPI/I2C/UART/CAN/PWM.

2. Arduino IDE & Cú pháp lập trình
- Arduino IDE: Viết tắt Arduino Integrated Development Environment, dựa trên C/C++, hỗ trợ Arduino/ESP/ARM/PIC, trang cộng đồng VN: http://arduino.vn/ (arduino.vn/reference).
- Quy trình nạp: Cài driver USB → Chọn đúng Board & Port (COM) trong Tools → Verify (biên dịch kiểm lỗi) → Upload (nạp).
- 2 hàm cấu trúc: setup() (chạy 1 lần khi bật nguồn/reset) và loop() (chạy lặp vô hạn).
- Hằng số: HIGH (= 1, 5V), LOW (= 0, 0V), INPUT, OUTPUT, INPUT_PULLUP (chưa nhấn = HIGH, nhấn nối GND = LOW).
- Digital I/O (3 hàm): pinMode(pin, mode), digitalWrite(pin, HIGH/LOW), digitalRead(pin).
- Analog I/O (3 hàm): analogRead(pin) (0–1023, dùng cho quang trở/LM35/âm thanh), analogWrite(pin, 0–255) (xung PWM; 128 ≈ 50%), analogReference().
- Thời gian & Serial: delay(ms) (delay(1000) = 1 giây), Serial.begin(9600) (tốc độ 9600 baud), Serial.print(), Serial.println().
- Hàm xử lý giá trị: map(value, fromLow, fromHigh, toLow, toHigh), constrain(x, min, max), pulseIn(pin, HIGH).

3. Thực hành linh kiện & Mạng
- LED & LED 7 đoạn: Cần điện trở hạn dòng; Common Anode sáng ở mức LOW, Common Cathode sáng ở mức HIGH.
- LCD 16x2 (LiquidCrystal.h): lcd.begin(16, 2) (16 cột, 2 dòng); lcd.setCursor(cột, hàng) (đánh số từ 0, mặc định (0, 0)); lcd.print("..."); lcd.clear().
- Động cơ Servo (Servo.h): myservo.attach(pin), myservo.write(góc) (0–180°).
- Remote IR: Tầm nhìn thẳng (line-of-sight), không xuyên tường, giải mã bằng thư viện IRremote.
- Relay tải lớn: Cần nguồn điện riêng tránh sụt áp/nhiễu hỏng vi điều khiển.
- Mạng LAN / Internet: LAN dùng IP tĩnh cùng lớp không trùng, HTTP cổng 80, đóng gói JSON, Arduino gửi dữ liệu đóng vai trò Client; ra Internet cần Router (NAT / Port Forwarding) hoặc Cloud (HTTP/MQTT); mô phỏng bằng Cisco Packet Tracer.

4.
- Cấu trúc điều khiển Arduino: if, if...else, switch/case, for, while, break, continue, return, goto.
- Các linh kiện thực hành bổ sung trong slide: LED RGB (3 kênh màu Đỏ–Lục–Lam), Bàn phím ma trận Keypad 4x4, Cảm biến khí gas (MQ-2), Cảm biến lực (FSR).

CÔNG THỨC TÍNH NHANH (ADC / LM35 / HC-SR04 / ARDUINO)

1. Chuyển đổi ADC n-bit (Arduino Uno: n = 10 => 2^10 - 1 = 1023, Vref = 5V)
- Số mức lượng tử: N = 2^n (8-bit: 256; 10-bit: 1024; 12-bit: 4096).
- Độ phân giải một bước: Delta = Dải đo / 2^n (vd: 100 kPa / 4096 ≈ 0,0244 kPa).
- Từ điện áp Vin → giá trị số ADC:
  ADC = (Vin / Vref) x (2^n - 1)
  (Mốc nhớ nhanh với 10-bit 5V: 0,75V → 153; 1,5V → 307; 2,5V → 512; 5V → 1023.)
- Từ giá trị số ADC → điện áp Vin:
  Vin = (ADC / (2^n - 1)) x Vref

2. Cảm biến nhiệt độ LM35 (hệ số 10 mV/°C = 0,01 V/°C)
- Từ điện áp ra Vout (V) → nhiệt độ:
  T (°C) = Vout / 0,01 = 100 x Vout (vd: 0,75V => 75°C)
- Từ analogRead() (Arduino 5V, 10-bit) → nhiệt độ:
  T (°C) = (ADC x 5,0 / 1023) x 100 ≈ ADC x 0,4888

3. Cảm biến siêu âm HC-SR04 (thời gian xung Echo t tính bằng µs từ pulseIn)
- Tốc độ âm thanh v ≈ 340–343 m/s ≈ 0,034 cm/µs, chia 2 vì sóng đi và về:
  d (cm) = (v x t) / 2 = 0,017 x t ≈ t / 58
- Mốc nhẩm nhanh: 500 µs = 8,5 cm | 1000 µs = 17 cm | 1160 µs = 20 cm | 2000 µs = 34 cm | 5000 µs = 85 cm.

4. Hàm map() & constrain() trong Arduino
- map(x, a, b, c, d) = floor((x - a) x (d - c) / (b - a)) + c (phép chia nguyên C++: map(512, 0, 1023, 0, 255) = 127; đổi nhanh 0–1023 → 0–255 bằng cách chia nguyên cho 4).
- constrain(x, min, max): nhỏ hơn min → trả min; lớn hơn max → trả max; nằm giữa → giữ nguyên x (vd constrain(5, 10, 150) = 10).
