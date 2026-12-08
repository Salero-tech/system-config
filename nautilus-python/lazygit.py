from gi.repository import Nautilus, GObject, Gio
import subprocess
import threading
import shutil


class KittyGit(GObject.GObject, Nautilus.MenuProvider):

    def __init__(self):
        super().__init__()
        self._has_lazygit = shutil.which("lazygit") is not None
        self._has_kitty = shutil.which("kitty") is not None

    # -------------------------
    # Utility
    # -------------------------

    def get_path(self, file_item):
        try:
            return file_item.get_location().get_path()
        except Exception:
            return None

    def get_git_root(self, path):
        try:
            result = subprocess.check_output(
                ["git", "-C", path, "rev-parse", "--show-toplevel"],
                stderr=subprocess.DEVNULL,
                timeout=2
            )
            return result.decode().strip()
        except Exception:
            return None

    # -------------------------
    # Async launcher (NON-BLOCKING)
    # -------------------------

    def launch_lazygit(self, repo_root):
        def worker():
            if not self._has_kitty or not self._has_lazygit:
                return

            try:
                subprocess.Popen([
                    "kitty",
                    "--directory", repo_root,
                    "lazygit"
                ])
            except Exception:
                pass

        threading.Thread(target=worker, daemon=True).start()

    # -------------------------
    # Action callback (Gio)
    # -------------------------

    def on_open_git(self, action, file_item):
        path = self.get_path(file_item)
        if not path:
            return

        repo_root = self.get_git_root(path)
        if not repo_root:
            return

        self.launch_lazygit(repo_root)

    # -------------------------
    # Menu creation (MODERN Gio.Menu)
    # -------------------------

    def _create_menu(self, file_item):
        path = self.get_path(file_item)
        if not path:
            return None

        if not self._has_lazygit or not self._has_kitty:
            return None

        repo_root = self.get_git_root(path)
        if not repo_root:
            return None

        menu = Gio.Menu()
        submenu = Gio.Menu()

        submenu.append("Open Git (LazyGit in Kitty)", "kittygit.open")

        menu.append_section(None, submenu)
        return menu

    # -------------------------
    # Nautilus entry points
    # -------------------------

    def get_file_items(self, files):
        if len(files) != 1:
            return []

        menu = self._create_menu(files[0])
        if not menu:
            return []

        action = Gio.SimpleAction.new("open", None)
        action.connect("activate", self.on_open_git, files[0])

        return [Nautilus.MenuItem.new(
            name="KittyGit::Root",
            label="Git",
            tip="Open LazyGit",
            icon="terminal"
        )]

    def get_background_items(self, file_item):
        menu = self._create_menu(file_item)
        if not menu:
            return []

        item = Nautilus.MenuItem(
            name="KittyGit::Background",
            label="Git",
            tip="Open LazyGit in repository"
        )

        item.connect("activate", self.on_open_git, file_item)
        return [item]