# 1. Dùng image nhẹ
FROM python:3.13-slim

# 2. Cài uv (siêu nhanh)
RUN pip install uv --no-cache

# 3. Tạo thư mục & copy code
WORKDIR /app
COPY . .

# 4. Cài langchain 1.0.3 TRƯỚC + requirements (tránh conflict)
RUN uv pip install --system -r requirements.txt && \
    uv pip install --system langchain==1.0.3 
    

# 5. Mở PORT (Render tự dùng $PORT)
EXPOSE 8000

# 6. Chạy uvicorn (dùng $PORT của Render)
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8888"]