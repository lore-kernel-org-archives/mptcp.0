Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682727;
	b=jFqNBGA/zGQ8sjEp3P5qf0yhOawXVY4N4wi4SAn63aNWigJmtAbwQ/HNgquuVb8ZNy0K
	 41IW+wU82U2r+1VhC3V5Wj7n8EJxwepvUh2AoYmFR/vuftO32+B/gBysHRLy37eWHNgfg
	 uDpjTtPthHzOvc2m7tKq/VggCA9BFXMPes7RY05IBjG4VcUo9YQx1NlWyfQ3GPoXViPzW
	 +jPewcS32iXmv1NmAC7ZENRC58h8GlBf2iC/ezg5AirhXYbdxYKBVZ2y2KTplF84rUSZG
	 I8PM9vbNe9w3URwx1dqoRRw2q7vAzz2+LFhHkB6ZTFlhwrMUUOZwpDABVxajX948Dwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682727;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VISYI3D5Js94PNfPlzKuAeDCkmAHvDgfdoAwjGxNhaU=;
	b=PJbthwGdsjQHrVgBJXzPSDcDIpsZa0HG58xTWcncRmzI+CR/33qBzgm98co+JIbUqyWa
	 y3WCWbyEZ/WwP9zqxEJCYy4OTOUoB1G7MY7kFQSDh6zGWGbU0yLpXRTVslKuR6NIjsmwG
	 2bNhqxtjPs2+DkKdmNTvIiFD0kF96fW/9F9iQzAhpRjd2KBbe1qZfjrAscJEEq04MgUPV
	 YdysGRm0pkzmfYzeFjj7Sa5VwnyqKV8Dvi+4opRBm2AotNhz+yQpHjL826PPmsS0uC0ra
	 9AmWV+Kb42jH2zpFeXQ4KNSV+xqNNnx5Rrvc6RtBGjGYwy5pxLaLiSVHKZHudnqIsBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkYU8sOj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5191606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 02:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkYU8sOj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45B21F000E4;
	Thu, 31 Dec 2026 02:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682727;
	bh=VISYI3D5Js94PNfPlzKuAeDCkmAHvDgfdoAwjGxNhaU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WkYU8sOjqzxAToviaZawq5R3eJyJnXJOWjGMMgc54Iyrhg0hfqtOgIDqC3ERAJjF9
	 eCFXeco+mS/bk70tQBxeKKwgUjj8c0su1H8Crxgtq1xDUt1vOCfUXD6tbrKiQComVg
	 66Qke/Ak6FIygilN8rNUaygxvrIzvbGyUCt3TiNS7RRnkSdO0RV6A6Ya7so6v/hlaf
	 e/eCFkZRUxobVB1VJmAGwaQJIZ01YQt2EC5CtncnQPr6sQH+5TCvSZlNqK++3pxowV
	 IA2n/UM2rx/ypKV+Sldgz9A3Cd3DDSQUSpsVS6zea5butHrbp6pCfN3wyXAGhIkCIl
	 nEAjvF2Q5dpsw==
Subject: Re: [PATCH mptcp-next v8 5/9] mptcp: reject MP_JOIN earlier
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Thu, 31 Dec 2026 02:05:26 +0000
Message-ID: <179868272633.3131.10008795903904677077@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-5-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-5-97918e12732b@kernel.org>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new check in subflow_token_join_request() turns a stale
  pm.accept_subflow == false into a definitive RST at SYN time.
- [Low] The new admission check in subflow_token_join_request() returns
  before mptcp_pm_get_local_id().
- [Low] At this commit, mptcp_join.sh still expects disallowed MP_JOINs
  to receive a SYN+ACK and to be counted in MPJoinRejected.

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the early check
  relies on mptcp_can_accept_new_subflow(), which only reads the cached…

--

mptcp: reject MP_JOIN earlier

This commit checks whether an MP_JOIN is allowed when the SYN is received,
instead of waiting for the establishment of the new subflow. Joins refused at
that point are counted in the new MPJoinDisallowed MIB counter and reset with
MPTCP_RST_EPROHIBIT, with or without SYN cookies.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 08b428f9c9021..522f7e4a72c0f 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c

[ ... ]

> @@ -126,12 +127,24 @@ static struct mptcp_sock *subflow_token_join_request(struct request_sock *req)
>  	msk = mptcp_token_get_sock(sock_net(req_to_sk(req)), subflow_req->token);
>  	if (!msk) {
>  		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINNOTOKEN);
> +		*reason = MPTCP_RST_EMPTCP;
> +		return NULL;
> +	}
> +
> +	/* Racy check: done again when creating the subflow, then the PM and
> +	 * the fallback are checked at finish_join time.
> +	 */
> +	if (!mptcp_can_accept_new_subflow(msk)) {

[Severity: Medium]
Can this check in subflow_token_join_request() (net/mptcp/subflow.c) refuse a
valid replacement subflow when pm.accept_subflow is still false, but a slot is
being released?

When the peer closes a subflow with a FIN, RST or RM_ADDR, the softirq path
only schedules the worker. The flag is set back to true later, once the worker
holds the msk socket lock. With limit_extra_subflows=1 on the server and the
single extra subflow being replaced:

softirq, RM_ADDR and FIN for the old subflow:
  mptcp_pm_rm_addr_received() / subflow_sched_work_if_closed()
    mptcp_schedule_work()

softirq, SYN + MP_JOIN for the new subflow:
  subflow_check_req()
    subflow_token_join_request()
      mptcp_can_accept_new_subflow() returns false
      MPJoinDisallowed is incremented, the SYN is reset

mptcp_worker():
  closes the old subflow
    __mptcp_pm_close_subflow()
      WRITE_ONCE(msk->pm.accept_subflow, true)

A Linux client with two subflow endpoints seems able to trigger this by
removing the one in use: the RM_ADDR, the FIN and the new SYN are then sent
almost back-to-back. The same could happen if the SYN overtakes an RM_ADDR or
a FIN sent on a slower path.

Before this patch, without SYN cookies, the flag was only read when the third
ACK was received, in subflow_syn_recv_sock(). That left at least one RTT for
the worker to run.

The comment says the check is done again when creating the subflow, but isn't
that only true for a stale "allowed" value? A stale "disallowed" value leads
to an immediate RST.

It also looks like the client would not retry this path automatically, because
mptcp_pm_create_subflow_or_signal_addr() marks the endpoint as used before
connecting:

	__clear_bit(local.addr.id, msk->pm.id_avail_bitmap);

Could this case be handled, or at least described in the comment and the
commit message?

[Severity: Low]
This isn't a bug introduced by this patch, but mptcp_can_accept_new_subflow()
in net/mptcp/subflow.c only reads the cached pm.accept_subflow flag. Can this
flag still be true when mptcp_pm_allow_new_subflow() will always refuse the
join?

In that case, the 3WHS completes and the subflow is only reset from
mptcp_finish_join(), as before.

With the in-kernel PM, fill_remote_addr() increments pm.extra_subflows without
clearing accept_subflow, and lowering limit_extra_subflows does not clear it
either. mptcp_pm_allow_new_subflow() then leaves the flag set when the limit
was already reached:

	ret = pm->extra_subflows < limit_extra_subflows;
	if (ret && ++pm->extra_subflows == limit_extra_subflows)
		WRITE_ONCE(pm->accept_subflow, false);

The commit message already documents these two cases.

With the userspace PM, __mptcp_pm_close_subflow() does not check the PM type,
so a failed __mptcp_subflow_connect() can set accept_subflow to true. If the
daemon then exits, the early check still lets the SYN through.

This second case is not in the commit message. The patch notes say it is fixed
by "mptcp: pm: userspace: don't set accept_subflow", in another series. Would
it be worth mentioning it in the commit message as well?

> +		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINDISALLOWED);

[Severity: Low]
Will some mptcp_join.sh subtests fail if the kernel and the selftests are both
at this exact commit?

subflow_token_join_request() now rejects these joins before the SYN+ACK and
increments MPJoinDisallowed. At this commit, chk_join_nr() in
tools/testing/selftests/net/mptcp/mptcp_join.sh still compares join_syn_rej
with the old counter:

	count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinRejected")

The subtests using join_syn_rej=1 are:

  - single subflow, limited by server
  - multiple subflows, limited by server
  - subflows limited by server w cookies
  - userspace pm type rejects join
  - userspace pm type prevents mp_prio

This is resolved later in the series by "selftests: mptcp: join: adapt to MPJ
rejected earlier", and the commit message announces it, so only a one-commit
bisection window remains.

> +		*reason = MPTCP_RST_EPROHIBIT;
> +		sock_put((struct sock *)msk);
>  		return NULL;
>  	}
>  
>  	local_id = mptcp_pm_get_local_id(msk, (struct sock_common *)req);
>  	if (local_id < 0) {
>  		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINNOIDFOUND);
> +		*reason = MPTCP_RST_EMPTCP;

[Severity: Low]
This isn't a functional problem, but could the commit message also mention the
effects of returning from subflow_token_join_request() (net/mptcp/subflow.c)
before mptcp_pm_get_local_id() is called?

Two visible behaviours seem to change for a disallowed MP_JOIN received on an
address which is not a known endpoint.

First, an implicit endpoint is no longer created. Before,
mptcp_pm_kernel_get_local_id() added one to the netns endpoint list, using an
address ID, even if the join was rejected afterwards:

	ret = mptcp_pm_nl_append_new_local_addr(pernet, entry, false);

Second, the counter and the reset reason are different when this allocation
would have failed, either with -ENOMEM or because the endpoint list is full:

	if (pernet->endpoints == MPTCP_PM_MAX_ADDR_ID) {
		ret = -ERANGE;
		goto out;
	}

Such a join was counted in MPJoinNoIdFound and reset with MPTCP_RST_EMPTCP. It
is now counted in MPJoinDisallowed and reset with MPTCP_RST_EPROHIBIT.

The commit message describes the similar effect on MPJoinPortSynRx and
MismatchPortSynRx, but not these two.

>  		sock_put((struct sock *)msk);
>  		return NULL;
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-reset-mpj-early-v8-0-97918e12732b%40kernel.org
