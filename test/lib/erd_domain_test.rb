require "test_helper"
require "rails_erd/domain"

# rails-erd がモデルを読み取って ER 図の元になるドメインを作れることを確かめるテスト。
# 図そのものの出力には Graphviz が必要なので、ここではドメインの内容だけを確かめる。
class ErdDomainTest < ActiveSupport::TestCase
  # User エンティティが name と email の属性を持つことを確かめる。
  #
  # 戻り値:: なし
  test "ER 図に User とその属性が含まれる" do
    Rails.application.eager_load!
    domain = RailsERD::Domain.generate

    user = domain.entities.find { |entity| entity.name == "User" }
    assert user, "User エンティティが無い"
    assert_equal %w[email name], user.attributes.map(&:name).sort & %w[email name]
  end
end
