Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797371;
	b=b+6/98HznhpJ7vla3reuOuYLaU9ZAgvzbA0Js70XqTFQ/A5AI2yePlMn35Z2hX/6f3oB
	 6kjzLO3GmKgY0Cy6lxm69o9t7XX8ipUjYpNSAwEQpN9BY8bzbsm9ABpRr6i+AsA5D9aVG
	 v8JrI00QbAk8FJm3AONljbjxaF9hKiyW4HEKgddz7vtQWNgVHMWR7tTdSKqnzrMW77NDT
	 HbbOZ3GgYHem5tFe77hsEB6XhtHrXTQf1wwwMz5h+YIEnBBBCNcINEw4JeTXRbrJVioL/
	 iATZdZVKuLuy+WsJPBSUMx7hViOtUR518YgbEKpDqTz54yjq6hMUSw0w1wPaNp8i0kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797371;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5Tj+uaMq19iy3nLyaYniPDyYtyOx8dFOA+YkgQ9EvWY=;
	b=PymV7p+D/NXpGDiV+fHmTNJA3UctvYa6CRFmcPSmbUujbDp2+eJZuQwoTJkU1wjjEtUr
	 ByJYA6WfzyIP96t0hp6AVZGgD6gvjnm90btv+A85UOqYzomAETzKBgnhslNKKhgeePzFH
	 8Pf2f+Gl3lsZPoFFkg9Z2KmbPD7kpv4YO06z0eXePXiWU60qjPui2DfLPOGLFcCrRD3ia
	 zIKkQtMKQyEiRgK+qzZinori8TF8fPXhCMdu/ERK/PZJ41lrnUjxAdI2xmcmHIzkDkEgK
	 iwkFiyvDgZVZn6rPl1k3ZA+4Wet64oVvZr8pr5MyQLfllA68fgXl0yfYVzpnmwjtwIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wo4QZw31;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E050D606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 09:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wo4QZw31
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C4991F000CA;
	Fri,  1 Jan 2027 09:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797370;
	bh=5Tj+uaMq19iy3nLyaYniPDyYtyOx8dFOA+YkgQ9EvWY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Wo4QZw31HrOL6ZIUhxrXXPb2eHjIEsZJgJYrDjTCwfiqKZH3Hz4lVEisdG2lVx9ks
	 0VpzQIz68kTMYM3uJZNz2XRKSXpSvUWiPH9T229CEUXIAiU/fKsKqkvb4WC1Y6J8/g
	 dPRY/ru3uDbl01p/uBwBik5mlaNaNCjFXxbVTzw1LvUeD+N82VmFW0w7vUGMVfMQOm
	 venQIVT8oWpK3x5/mxeCGVgwYz+Eo+P2Uj8tCB42Yg1EBPCxux/Y6uGsnw0udJ/rSZ
	 86pZnhFjVYTihfTvOvG2eLVI1CRFw5ppmEyMQRZBFmD08RLcP/hPNjx4sg2//Ef8WG
	 l7jfKODUoJo2w==
Subject: Re: [PATCH mptcp-next v9 10/13] mptcp: reject MP_JOIN earlier
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 01 Jan 2027 09:56:10 +0000
Message-ID: <179879737006.3131.18019361098988108450@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-10-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-10-1d4dd1835388@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new SYN-time check in mptcp_subflows_allowed()
  (net/mptcp/subflow.c) does not cover one case where the join is…
- [Low] With only this commit applied, three subtests of
  tools/testing/selftests/net/mptcp/mptcp_join.sh still expect the…
- [Low] The "subflows limited by server w cookies" subtest in
  syncookies_tests() (tools/testing/selftests/net/mptcp/mptcp_join.sh)…

--

mptcp: reject MP_JOIN earlier

This commit rejects a SYN + MP_JOIN directly when it is known that the join
will be refused: no extra subflows allowed by the PM, or a connection that is
not fully established. These early rejections are tracked with the new
MPJoinDisallowed counter, and MPJoinRejected is now only used for joins
rejected after the SYN+ACK. Joins over the limit of subflows are still
rejected at the end of the 3WHS, now also with SYN cookies.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 5200f2f90e14a..bd44243f99be1 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -101,6 +101,18 @@ static bool mptcp_can_accept_new_subflow(const struct mptcp_sock *msk)
>  		 READ_ONCE(msk->pm.accept_subflow));
>  }
>  
> +/* The limits might be reached: checked at the end of the 3WHS, e.g. another
> + * subflow being replaced by this new one might not be closed yet.
> + */
> +static bool mptcp_subflows_allowed(const struct mptcp_sock *msk)
> +{
> +	if (!mptcp_is_fully_established((void *)msk))
> +		return false;
> +
> +	return mptcp_pm_is_userspace(msk) ? mptcp_userspace_pm_active(msk) :
> +					    mptcp_pm_get_limit_extra_subflows(msk);
> +}

[Severity: Low]
Can a join that is certain to be rejected still go through the full 3WHS
here, when the subflows limit is raised from 0 during the connection?

For the in-kernel PM, mptcp_subflows_allowed() only reads the current
per-netns limit. The final check, mptcp_can_accept_new_subflow(), reads the
per-connection flag msk->pm.accept_subflow instead.

That flag is only derived from the limit when the connection is created:

net/mptcp/pm_kernel.c:mptcp_pm_kernel_init() {
    ...
	WRITE_ONCE(pm->accept_subflow, subflows_allowed);
    ...
}

mptcp_pm_nl_set_limits_doit() only updates pernet->limit_extra_subflows, not
the flag of the existing connections. The only other place setting the flag to
true is __mptcp_pm_close_subflow() in net/mptcp/protocol.h, which returns
early when extra_subflows is 0.

So with a connection created while the limit is 0, and the limit then raised
to 2, for example, an MP_JOIN for this connection would give:

subflow_check_req()
   mptcp_subflows_allowed() returns true
   SYN+ACK is sent
subflow_syn_recv_sock()
   mptcp_can_accept_new_subflow() returns false
   MPJoinRejected is incremented, and the subflow is reset

This would repeat for every join, as long as no extra subflow has been
counted and closed on this msk.

It looks like the situation described in the commit message:

  This avoids situations where the 3WHS is done, then the joined subflow
  is rejected.

The reason given for deferring the check, a subflow being replaced which is
not closed yet, doesn't seem to apply because extra_subflows is 0. With SYN
cookies, this case was rejected at SYN time before this patch.

Could the join also be rejected early when accept_subflow is false and no
extra subflows are counted? Or could this remaining case be mentioned in the
commit message?

[ ... ]

> @@ -261,6 +273,12 @@ static int subflow_check_req(struct request_sock *req,
>  			return -EPERM;
>  		}
>  
> +		if (!mptcp_subflows_allowed(subflow_req->msk)) {
> +			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINDISALLOWED);
> +			subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
> +			return -EPERM;
> +		}
> +

[Severity: Low]
With only this commit applied, would three subtests of
tools/testing/selftests/net/mptcp/mptcp_join.sh fail, e.g. during a
bisection?

  - "single subflow, limited by server" in subflows_tests()
  - "userspace pm type rejects join" in userspace_tests()
  - "userspace pm type prevents mp_prio" in userspace_tests()

They all still expect one SYN/ACK and MPJoinRejected=1:

	join_syn_rej=1 \
		chk_join_nr 1 1 0

In these subtests, the server limit is 0, or the userspace PM is used on the
server side without a listener. subflow_check_req() now rejects these joins at
SYN time and increments MPJoinDisallowed, so chk_join_nr() should report
failures for both the SYN/ACK and the rejected counts.

This is resolved later in the series by "selftests: mptcp: join: adapt to MPJ
rejected earlier", which switches the three subtests to:

	join_disallowed=1 chk_join_nr 1 0 0

The commit message also announces it, so only a gap of one commit remains. Is
this gap acceptable for bisection?

>  		if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
>  			pr_debug("syn inet_sport=%d %d\n",
>  				 ntohs(inet_sk(sk_listener)->inet_sport),
> @@ -286,15 +304,8 @@ static int subflow_check_req(struct request_sock *req,
>  
>  		subflow_req_create_thmac(subflow_req);
>  
> -		if (unlikely(req->syncookie)) {
> -			if (!mptcp_can_accept_new_subflow(subflow_req->msk)) {
> -				SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINREJECTED);
> -				subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
> -				return -EPERM;
> -			}
> -
> +		if (unlikely(req->syncookie))
>  			subflow_init_req_cookie_join_save(subflow_req, skb);
> -		}

[Severity: Low]
Should the "subflows limited by server w cookies" subtest be adapted to this
change as well?

In syncookies_tests() from tools/testing/selftests/net/mptcp/mptcp_join.sh, it
still expects one SYN/ACK for two joins:

	join_syn_rej=1 \
		chk_join_nr 2 1 1

This relied on the limit check removed here from the syncookie branch of
subflow_check_req(). The server limit is 1 in this subtest, so
mptcp_subflows_allowed() returns true for both SYNs. Both then get a SYN/ACK,
and the join over the limit is rejected later in subflow_syn_recv_sock().

The subtest still passes, because chk_join_nr() tolerates more SYN/ACKs than
expected when tcp_syncookies is set to 2:

	if [ "$with_cookie" != 2 ] || [ "$count" -le "$syn_ack_nr" ] || [ "$count" -gt "$syn_nr" ]; then

It then cannot tell a rejection at SYN time from one after the SYN+ACK, and
the new behaviour with SYN cookies is not verified.

This is still the case at the end of the series. The commit "selftests: mptcp:
join: adapt to MPJ rejected earlier" says that the subtests reaching the limit
are not modified because the joins are still rejected after the SYN+ACK, but
this one expects a single SYN/ACK.

Simply switching to "chk_join_nr 2 2 1" could fail on older kernels, where the
second SYN can be rejected early. Could the expected value depend on the
presence of the MPJoinDisallowed counter, as done in chk_join_nr() for the
other subtests? Otherwise, could a comment explain why 1 is kept?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388%40kernel.org
