<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>@yield('title', 'Admin Panel')</title>

    {{-- Tailwind CSS --}}
    <script src="https://cdn.tailwindcss.com"></script>

    {{-- Remix Icons --}}
    <link
        href="https://cdn.jsdelivr.net/npm/remixicon@4.5.0/fonts/remixicon.css"
        rel="stylesheet"
    />

</head>

<body class="bg-gray-100 min-h-screen">

{{-- Navbar --}}
<nav class="bg-white shadow-md">

    <div class="max-w-7xl mx-auto px-6 py-4 flex items-center justify-between">

        {{-- Logo --}}
        <h1 class="text-2xl font-bold text-indigo-600">
            Admin Panel
        </h1>

        {{-- Menu centré --}}
        @auth('admin')
        <div class="flex items-center gap-8 absolute left-1/2 transform -translate-x-1/2">
            <a href="{{ route('biens.index') }}"
               class="text-gray-700 hover:text-indigo-600 font-medium">
                <i class="ri-home-4-line"></i>
                Biens
            </a>

            <a href=""
               class="text-gray-700 hover:text-indigo-600 font-medium">
                <i class="ri-user-star-line"></i>
                Agents
            </a>
        </div>
        @endauth

        {{-- Partie droite --}}
        @auth('admin')
        <div class="flex items-center gap-4">
            <span class="text-gray-700 font-medium">
                {{ auth('admin')->user()->name }}
            </span>

            <form action="{{ route('logout') }}" method="POST">
                @csrf

                <button
                    type="submit"
                    class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-lg transition"
                >
                    <i class="ri-logout-box-r-line"></i>
                    Logout
                </button>
            </form>
        </div>
        @endauth

    </div>

</nav>

    {{-- Content --}}
    <main class="p-6">
        @yield('content')
    </main>

</body>
</html>