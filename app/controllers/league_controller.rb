# frozen_string_literal: true

class LeagueController < ApplicationController
  before_action :authenticate_user!
end
