Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins(
      "http://localhost:3000",
      "https://desire-hospital-ui.vercel.app",
      "https://desire-hospital-ui-c5mn.vercel.app",
      "https://desire-hospital-ui-c5mn-o7qhw1fqm-spider765s-projects.vercel.app",
      "https://desire-hospital-ui-c5mn-ooxqdnac2-spider765s-projects.vercel.app",
      "https://desire-hospital-ui-c5mn-a0i8yeadx-spider765s-projects.vercel.app",
      %r{\Ahttps://desire-hospital-[a-z0-9]+-spider765s-projects\.vercel\.app\z}

    )

    resource "*",
      headers: :any,
      methods: %i[get post put patch delete options head],
      credentials: true,
      expose: [ "Authorization" ]
  end
end
