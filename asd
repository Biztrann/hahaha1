#0. KHUNG CHUNG
app = Flask(__name__)
DATABASE = 'MyDataBase.db'

def get_db():
    conn = sqlite3.connect(DATABASE)
    conn.row_factory = sqlite3.Row
    return conn

#1. CAU 1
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
    rows = [
        # 5 dong KHAC NHAU
    ]
    conn = get_db()
    conn.executemany(sql, rows)
    conn.commit()
    conn.close()

@app.route('/', methods=['GET'])
def index():
    return '<STT>_<HoVaTen>_<MaDe>'

#2. CAU 2: GET & DELETE

--- Cau 2a - KIEU A: GET /<Bang> ---
@app.route('/<Bang>', methods=['GET'])
def get_<Bang>():
    conn = get_db()
    rows = conn.execute('SELECT * FROM <Bang> ORDER BY <ID>').fetchall()
    conn.close()
    return jsonify([dict(r) for r in rows]), 200


--- Cau 2a - KIEU B: GET /<Bang>?id=<ID> ---
@app.route('/<Bang>', methods=['GET'])
def get_<Bang>():
    item_id = request.args.get('id', type=int)
    if item_id is None:
        return jsonify({'error': '<Bang> not found'}), 404

    conn = get_db()
    row = conn.execute('SELECT * FROM <Bang> WHERE <ID> = ?', (item_id,)).fetchone()
    conn.close()

    if row is None:
        return jsonify({'error': '<Bang> not found'}), 404
    return jsonify(dict(row)), 200


--- Cau 2b: DELETE /<Bang>?id=<ID> ---
@app.route('/<Bang>', methods=['DELETE'])
def delete_<Bang>():
    item_id = request.args.get('id')
    conn = get_db()
    cur = conn.execute('DELETE FROM <Bang> WHERE <ID> = ?', (item_id,))
    conn.commit()
    deleted = cur.rowcount > 0
    conn.close()

    if not deleted:
        return jsonify({'deleted': False}), 404
    return jsonify({'deleted': True}), 200

#3. CAU 3: POST & PUT

COLS = ['Cot1', 'Cot2', ...] (tat ca TRU <ID>)

--- Cau 3a: POST /<Bang> ---
@app.route('/<Bang>', methods=['POST'])
def add_<Bang>():
    data = request.get_json()
    values = [data[c] for c in COLS]

    conn = get_db()
    cur = conn.execute(
        'INSERT INTO <Bang> (Cot1, Cot2, ...) VALUES (?, ?, ...)', values
    )
    conn.commit()
    new_id = cur.lastrowid
    conn.close()
    return jsonify({'<ID>': new_id}), 201


--- Cau 3b: PUT /<Bang> ---
@app.route('/<Bang>', methods=['PUT'])
def update_<Bang>():
    data = request.get_json()
    item_id = data.get('<ID>')

    conn = get_db()
    exists = conn.execute(
        'SELECT 1 FROM <Bang> WHERE <ID> = ?', (item_id,)
    ).fetchone()
    if exists is None:
        conn.close()
        return jsonify({'updated': False}), 404

    for c in COLS:
        if c in data:
            conn.execute(
                f'UPDATE <Bang> SET {c} = ? WHERE <ID> = ?', (data[c], item_id)
            )
    conn.commit()
    conn.close()
    return jsonify({'updated': True}), 200

#4. CAU 4

COLS = [...]

--- Cau 4a: GET /<Bang>/exists?A=...&B=... ---
@app.route('/<Bang>/exists', methods=['GET'])
def <bang>_exists():
    # 1. Lay 2 tham so tu query string
    a = request.args.get('<CotA>', '')
    b = request.args.get('<CotB>', '')

    # 2. Kiem tra khop chinh xac ca 2 cot tren cung 1 dong
    conn = get_db()
    row = conn.execute(
        'SELECT 1 FROM <Bang> WHERE <CotA> = ? AND <CotB> = ?', (a, b)
    ).fetchone()
    conn.close()

    # 3. Tra ve True neu ton tai, nguoc lai False
    return jsonify({'exists': row is not None}), 200


--- Cau 4b: GET /<Bang>/search?q=... ---
@app.route('/<Bang>/search', methods=['GET'])
def search_<bang>():
    # 1. Lay chuoi q va boc % hai dau
    p = '%' + request.args.get('q', '') + '%'

    # 2. Tim gan dung bang LIKE tren cac cot de yeu cau, sap theo <ID>
    conn = get_db()
    rows = conn.execute(
        'SELECT * FROM <Bang> WHERE <Cot1> LIKE ? OR <Cot2> LIKE ? ... ORDER BY <ID>', (p, p, p...)
    ).fetchall()
    conn.close()

    # 3. Tra ve mang JSON
    return jsonify([dict(r) for r in rows]), 200


--- Cau 4c ---

[DANG 1] Bang chinh, KHONG kiem tra 404:
    # Loc truc tiep tren bang chinh theo khoa ngoai (CourseID / PostID), rong tra []
    conn = get_db()
    rows = conn.execute(
        'SELECT * FROM <Bang> WHERE <CotLoc> = ? ORDER BY <ID>', (<ThamSoHam>,)
    ).fetchall()
    conn.close()
    return jsonify([dict(r) for r in rows]), 200

[DANG 2] 1 bang rieng + CO kiem tra bang cha 404:
    conn = get_db()
    # 1. Kiem tra ban ghi cha ton tai
    if conn.execute('SELECT 1 FROM <Bang> WHERE <ID> = ?', (<ThamSoHam>,)).fetchone() is None:
        conn.close()
        return jsonify({'error': '<Bang> not found'}), 404
    # 2. Lay dung cac cot de yeu cau tu bang con
    rows = conn.execute(
        'SELECT cot1, cot2, ... FROM <BangCon> WHERE <KhoaNgoai> = ? ORDER BY <CotSapXep>',
        (item_id,)
    ).fetchall()
    conn.close()
    return jsonify([dict(r) for r in rows]), 200

[DANG 3] 2 bang phu + CO kiem tra bang cha 404:
    conn = get_db()
    # 1. Kiem tra ban ghi cha ton tai
    if conn.execute('SELECT 1 FROM <Bang> WHERE <ID> = ?', (item_id,)).fetchone() is None:
        conn.close()
        return jsonify({'error': '<Bang> not found'}), 404
    # 2. Noi 2 bang phu qua khoa chung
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


--- Cau 4d: POST /<Bang>/bulk ---
@app.route('/<Bang>/bulk', methods=['POST'])
def add_<Bang>_bulk():
    # 1. Kiem tra JSON phai la danh sach khong rong
    data = request.get_json()
    if not isinstance(data, list) or len(data) == 0:
        return jsonify({'inserted': 0}), 400

    # 2. Chen toan bo danh sach bang executemany roi commit 1 lan
    rows = [[item[c] for c in COLS] for item in data]
    conn = get_db()
    conn.executemany(
        'INSERT INTO <Bang> (Cot1, Cot2, ...) VALUES (?, ?, ...)', rows
    )
    conn.commit()
    conn.close()

    # 3. Tra ve so ban ghi da chen
    return jsonify({'inserted': len(data)}), 201



#5. CAU 5: ClientWeb
   * Khai bao COLS = ['<ID>', 'Cot1', ...] (DU CA COT <ID>)

--- KIEU A: #client_get():---
COLS = ['<ID>', 'Cot1', 'Cot2', ...]

PAGE = """
<style>
    table, th, td {
        border: 1px solid #888;
        border-collapse: collapse;
        padding: 6px;
    }
</style>
<h1>Danh sách <Bang></h1>
<table>
    <tr>
        {% for c in columns %}
            <th>{{ c }}</th>
        {% endfor %}
    </tr>
    {% for r in rows %}
        <tr>
            {% for c in columns %}
                <td>{{ r[c] }}</td>
            {% endfor %}
        </tr>
    {% endfor %}
</table>
"""

def client_get():
    r = requests.get(BASE + '/<Bang>', timeout=3)
    return r.json()

@client_app.route('/', methods=['GET'])
def client_page():
    rows = client_get()
    return render_template_string(PAGE, columns=COLS, rows=rows)


--- KIEU B: # client_get(id):---
COLS = ['<ID>', 'Cot1', 'Cot2', ...]

PAGE = """
<style>
    table, th, td {
        border: 1px solid #888;
        border-collapse: collapse;
        padding: 6px;
    }
</style>
<h1>Thông tin <Bang></h1>
{% if item %}
<table>
    <tr>
        {% for c in columns %}
            <th>{{ c }}</th>
        {% endfor %}
    </tr>
    <tr>
        {% for c in columns %}
            <td>{{ item[c] }}</td>
        {% endfor %}
    </tr>
</table>
{% else %}
<p>Không tìm thấy</p>
{% endif %}
"""

def client_get(id):
    r = requests.get(BASE + '/<Bang>', params={'id': id}, timeout=3)
    if r.status_code == 404:
        return None
    return r.json()

@client_app.route('/', methods=['GET'])
def client_page():
    item = client_get(request.args.get('id'))
    return render_template_string(PAGE, columns=COLS, item=item)
