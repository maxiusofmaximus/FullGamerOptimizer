import tkinter as tk
from tkinter import messagebox
import subprocess
import os

# Rutas a los scripts .bat
opt_script = os.path.join(os.path.dirname(__file__), "optimize.bat")
rest_script = os.path.join(os.path.dirname(__file__), "restore.bat")

def run_script(script_path):
    try:
        subprocess.run(["powershell", "Start-Process", script_path, "-Verb", "runAs"], shell=True)
    except Exception as e:
        messagebox.showerror("Error", f"No se pudo ejecutar:\n{e}")

root = tk.Tk()
root.title("Full Gamer Optimizer - Windows 11")
root.geometry("400x250")
root.configure(bg="#1e1e1e")

label = tk.Label(root, text="⚡ Full Gamer Optimizer ⚡", font=("Arial", 16, "bold"), bg="#1e1e1e", fg="lime")
label.pack(pady=20)

btn_opt = tk.Button(root, text="🚀 Optimizar PC para Gaming", font=("Arial", 12), bg="green", fg="white", width=30,
                    command=lambda: run_script(opt_script))
btn_opt.pack(pady=10)

btn_restore = tk.Button(root, text="🔄 Restaurar Configuración", font=("Arial", 12), bg="red", fg="white", width=30,
                        command=lambda: run_script(rest_script))
btn_restore.pack(pady=10)

label2 = tk.Label(root, text="Reinicia tu PC después de aplicar cambios", bg="#1e1e1e", fg="gray")
label2.pack(pady=20)

root.mainloop()
