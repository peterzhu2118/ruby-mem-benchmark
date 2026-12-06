class TestResultsController < ApplicationController
  before_action :set_test_result, :only => [:show, :edit, :update, :destroy]

  def index
    @test_results = TestResult.where(:active => true).order(:created_at)
  end

  def show
    respond_to(:html, :json)
  end

  def new
    @test_result = TestResult.new
  end

  def edit
    respond_to(:html, :json)
  end

  def create
    @test_result = TestResult.new(test_result_params)
    if @test_result.save
      redirect_to(@test_result, :notice => "TestResult was successfully created.")
    else
      render(:new, :status => :unprocessable_entity)
    end
  end

  def update
    @test_result = TestResult.new(test_result_params)
    if @test_result.save
      redirect_to(@test_result, :notice => "TestResult was successfully updated.")
    else
      render(:edit, :status => :unprocessable_entity)
    end
  end

  def destroy
    @test_result.destroy!
    redirect_to(test_results_path, :notice => "TestResult was successfully destroyed.", :status => :see_other)
  end

  private

  def set_test_result
    @test_result = TestResult.find(params[:id])
  end

  def test_result_params
    params.require(:test_result).permit(:sanitize, :evaluate, :info, :match)
  end
end
