class ContactsController < ApplicationController
  def index
    @contacts = Contact.all
  end

  def show
    @contact = Contact.find(params[:id])
  end

  def new
    @contact = Contact.new
  end

  def create
    @contact = Contact.new(contact_params)
    if @contact.save
      flash[:notice] = "contact created successfuly"
      redirect_to contacts_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
     @contact = Contact.find(params[:id])
  end

  def update
    @contact = Contact.find(params[:id])
      if @contact.update(contact_params)
          flash[:notice] = "Contact updated successfuly"

    redirect_to contact_path(@contact)
      else
    render :edit, status: :unprocessable_entity
      end
  end

  def destroy
    @contact = Contact.find(params[:id])
    @contact.destroy
    flash[:notice] = "Contact deleted!"
    redirect_to contacts_path
  end

  def contact_params
      params.expect(contact: [ :name, :phone, :email, :notes ])
  end
end
