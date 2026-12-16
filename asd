app = Flask(__name__)
DATABASE = 'MyDataBase.db'      # BẮT BUỘC đúng tên biến DATABASE

def get_db():
    conn = sqlite3.connect(DATABASE)
    conn.row_factory = sqlite3.Row   # Cho phép đổi dòng SQL thành dict(r)
    return conn

def init_db():
    sql = """
        CREATE TABLE IF NOT EXISTS <Bang> (
            <ID>   INTEGER PRIMARY KEY AUTOINCREMENT,
            <Cot1> TEXT,
            <Cot2> INTEGER
        )
    """
    conn = get_db()
    conn.execute(sql)
    conn.commit()
    conn.close()

def seed_data():
    sql = "INSERT INTO <Bang> (<Cot1>, <Cot2>) VALUES (?, ?)"
    rows = [ ... ]   # Đúng 5 dòng KHÁC NHAU, mọi cột đều có giá trị, bỏ <ID>
    conn = get_db()
    conn.executemany(sql, rows)
    conn.commit()
    conn.close()

@app.route('/')
def index():
    return '<STT>_<HoVaTen>_<MaDe>'

conn = get_db()
rows = conn.execute('SELECT * FROM <Bang> ORDER BY <ID>').fetchall()
conn.close()
return jsonify([dict(r) for r in rows]), 200

item_id = request.args.get('id', type=int)
if item_id is None:
    return jsonify({'error': '<Bang> not found'}), 404

conn = get_db()
row = conn.execute('SELECT * FROM <Bang> WHERE <ID> = ?', (item_id,)).fetchone()
conn.close()

if row is None:
    return jsonify({'error': '<Bang> not found'}), 404
return jsonify(dict(row)), 200

item_id = request.args.get('id')
conn = get_db()
cur = conn.execute('DELETE FROM <Bang> WHERE <ID> = ?', (item_id,))
conn.commit()
deleted = cur.rowcount > 0
conn.close()

if not deleted:
    return jsonify({'deleted': False}), 404
return jsonify({'deleted': True}), 200

# Câu 3a: POST /<Bang>
data = request.get_json()
values = [data[c] for c in COLS]
conn = get_db()
cur = conn.execute('INSERT INTO <Bang> (c1, c2, ...) VALUES (?, ?, ...)', values)
conn.commit()
new_id = cur.lastrowid
conn.close()
return jsonify({'<ID>': new_id}), 201

# Câu 3b: PUT /<Bang> (bản vòng lặp for 3 dòng — cập nhật động)
data = request.get_json()
item_id = data.get('<ID>')
conn = get_db()
exists = conn.execute('SELECT 1 FROM <Bang> WHERE <ID> = ?', (item_id,)).fetchone()
if exists is None:
    conn.close()
    return jsonify({'updated': False}), 404

for c in COLS:
    if c in data:
        conn.execute(f'UPDATE <Bang> SET {c} = ? WHERE <ID> = ?', (data[c], item_id))
conn.commit()
conn.close()
return jsonify({'updated': True}), 200

# 1. Lấy 2 tham số từ query string
a = request.args.get('A', '')
b = request.args.get('B', '')
# 2. Kiểm tra khớp chính xác cả 2 cột trên cùng 1 dòng
conn = get_db()
row = conn.execute('SELECT 1 FROM <Bang> WHERE A = ? AND B = ?', (a, b)).fetchone()
conn.close()
# 3. Trả về True nếu tồn tại, False nếu không (đều mã 200)
return jsonify({'exists': row is not None}), 200

# 1. Lấy chuỗi q và bọc % hai đầu (q rỗng -> '%%' khớp mọi bản ghi)
p = '%' + request.args.get('q', '') + '%'
# 2. Tìm gần đúng bằng LIKE trên các cột đề yêu cầu, sắp theo <ID>
conn = get_db()
rows = conn.execute(
    'SELECT * FROM <Bang> WHERE c1 LIKE ? OR c2 LIKE ? ... ORDER BY <ID>',
    [p] * SO_COT
).fetchall()
conn.close()
# 3. Trả về danh sách JSON
return jsonify([dict(r) for r in rows]), 200

# Lọc trực tiếp bảng chính theo khóa ngoài (VD CourseID / PostID), rỗng trả []
conn = get_db()
rows = conn.execute(
    'SELECT * FROM <Bang> WHERE <CotLoc> = ? ORDER BY <ID>', (val_id,)
).fetchall()
conn.close()
return jsonify([dict(r) for r in rows]), 200

conn = get_db()
# 1. Kiểm tra bản ghi cha tồn tại
if conn.execute('SELECT 1 FROM <Bang> WHERE <ID> = ?', (item_id,)).fetchone() is None:
    conn.close()
    return jsonify({'error': '<Bang> not found'}), 404
# 2. Lấy đúng các cột đề yêu cầu từ bảng con
rows = conn.execute(
    'SELECT cot1, cot2, ... FROM <BangCon> WHERE <KhoaNgoai> = ? ORDER BY <CotSapXep>',
    (item_id,)
).fetchall()
conn.close()
return jsonify([dict(r) for r in rows]), 200

conn = get_db()
# 1. Kiểm tra bản ghi cha tồn tại
if conn.execute('SELECT 1 FROM <Bang> WHERE <ID> = ?', (item_id,)).fetchone() is None:
    conn.close()
    return jsonify({'error': '<Bang> not found'}), 404
# 2. Nối 2 bảng phụ qua khóa chung
sql = """
    SELECT o.<Cot1>, o.<Cot2>, d.<Cot3>
    FROM <Bang1> o
    JOIN <Bang2> d ON d.<KhoaChung> = o.<KhoaChung>
    WHERE d.<ID> = ?
    ORDER BY o.<CotSapXep>
"""
rows = conn.execute(sql, (item_id,)).fetchall()
conn.close()
return jsonify([dict(r) for r in rows]), 200

# 1. Kiểm tra JSON phải là danh sách không rỗng
data = request.get_json()
if not isinstance(data, list) or len(data) == 0:
    return jsonify({'inserted': 0}), 400
# 2. Chèn toàn bộ danh sách bằng executemany rồi commit 1 lần
rows = [[item[c] for c in COLS] for item in data]
conn = get_db()
conn.executemany('INSERT INTO <Bang> (c1, c2, ...) VALUES (?, ?, ...)', rows)
conn.commit()
conn.close()
# 3. Trả số bản ghi đã chèn (mã 201)
return jsonify({'inserted': len(data)}), 201

PAGE = """
<style>
    table, th, td { border: 1px solid #888; border-collapse: collapse; padding: 6px; }
</style>
<h1>Danh sách <Bang></h1>
<table>
    <tr>{% for c in columns %}<th>{{ c }}</th>{% endfor %}</tr>
    {% for r in data %}
    <tr>{% for c in columns %}<td>{{ r[c] }}</td>{% endfor %}</tr>
    {% endfor %}
</table>
"""

def client_get():
    r = requests.get(BASE + '/<Bang>', timeout=3)
    return r.json()

@client_app.route('/')
def client_page():
    data = client_get()
    return render_template_string(PAGE, columns=COLS, data=data)

PAGE = """
<style>
    table, th, td { border: 1px solid #888; border-collapse: collapse; padding: 6px; }
</style>
<h1>Thông tin <Bang></h1>
{% if data %}
<table>
    <tr>{% for c in columns %}<th>{{ c }}</th>{% endfor %}</tr>
    <tr>{% for c in columns %}<td>{{ data[c] }}</td>{% endfor %}</tr>
</table>
{% else %}
<p>Không tìm thấy</p>
{% endif %}
"""

def client_get(id):
    r = requests.get(BASE + '/<Bang>', params={'id': id}, timeout=3)
    if r.status_code == 404: return None
    return r.json()

@client_app.route('/')
def client_page():
    id = request.args.get('id')
    data = client_get(id)
    return render_template_string(PAGE, columns=COLS, data=data)
