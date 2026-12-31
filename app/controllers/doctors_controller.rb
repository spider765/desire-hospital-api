# app/controllers/doctors_controller.rb
class DoctorsController < ApplicationController
  def index
    render json: { doctors: Doctor.all.map { |doctor| public_json(doctor) } }
  end

  def show
    render json: { doctor: public_json(Doctor.find(params[:id])) }
  end

  private

  def public_json(doctor)
    doctor.as_json(only: %i[id name specialty description]).merge(
      image_url: doctor.image_url.present? ? url_for_image(doctor.image_url.url) : nil
    )
  end

  def url_for_image(path)
    "#{request.base_url}#{path}"
  end
end
