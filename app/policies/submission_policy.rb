class SubmissionPolicy < ApplicationPolicy
  def create?
    user.present?
  end

  def show?
    admin? || owner?
  end

  def update?
    admin?
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      user&.admin? ? scope.all : scope.where(user_id: user&.id)
    end
  end
end
