import categoryLink from "discourse/helpers/category-link";
import discourseTags from "discourse/helpers/discourse-tags";
import Component from '@glimmer/component';
import { eq,not } from "truth-helpers";

export default class TopicTagsMobile extends Component {

  <template>
    <td class="topic-card__tags">
      {{categoryLink @topic.category}}
      {{#if @topic.tags}}
        {{#if @topic.tags.[0]}}
          {{#if (not (eq @topic.tags.[0] "Premium"))}}
            <br/>
          {{/if}}
        {{/if}}
        {{#each @topic.tags as |tag|}}
        
          <a href="/tag/{{tag}}" data-tag-name="{{tag}}" class="discourse-tag box" style="margin-bottom:2px;font-size:smaller;">{{tag}}</a>
            {{#if (eq tag "Premium")}}
            <br/>
          {{/if}}
        {{/each}}
      {{/if}}
    </td>
  </template>;


}
