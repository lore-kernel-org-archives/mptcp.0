Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355464;
	b=SiiFfZedfyZA1EZumcIRX1H2IH6qWzMgWutcWJnelGAiaMjZTu43s2oK488QP/Xvhuns
	 m2c45cpDd6PpWXcxhHoxX+hc2bKcvCQuYvgwOmvmoXdI9hRywebmjICyWtdvHKWtUQn8v
	 4MxANgSNb36RZVHqyC1iqATpgq/At3kMshh0avtmC4J3kMHvJnHBJhQECwbkeM+3/eG01
	 tL/9OXGet5aBRfefxa5LA5QxNUjDdR1S9sH+SzPnMh4dJdLIoAzV169XiSPAiVrQJqsgd
	 kXycfgLgIh5bp6HsphWO/9XO0PZIzD5Sq/1Oa3r+omdibyGUtciiavr1aqvpUG4h+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355464;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4C/gZva3MT2ZX5kzYzb56+ukTFi7I5kysiBlCM/Kr0o=;
	b=j/dE/p+lSv0Bt5J4nrQ1D6NT4N7l5LuWVyCh2k7Jy/fzl3w8pVbc5+bAdmKhHbv+L/3Q
	 +6Ei6qrWAdO4mOppmIFzM/QuQ5aAXR5cfuxMQ2zKWfDDndIKkUhxKsgseTei+g4MpMkiv
	 laDcDy5/MRAp5YKoj7IW3hbe2CKL2TBAf53cUXH0oVS+Rt2LDdu5SipdnSVbX340DxLWa
	 HlIwuLe5VHDrte1p7zJZhZORo/BhXetG+utkTJC7zNocJAKVWER+gku97NO7h9ScPjXF7
	 eNArxoGxxBupE5xSPYdq+usoBh/x2B6Rl48wBCbvo9rEpbPWwTLHPRef5IdeObWcPDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdZYCKWd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE13606A31A
	for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 07:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdZYCKWd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EF591F000D9;
	Sun, 27 Dec 2026 07:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355464;
	bh=4C/gZva3MT2ZX5kzYzb56+ukTFi7I5kysiBlCM/Kr0o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VdZYCKWd+FGHJxe7jsc2u2oJKRGltOhCEZD9VthodO8jJgYs/IDvspTDeweOOOLGH
	 JM0GI89P57liEIdxDRpN3McHhT1QZ75TG0henQ3t+lPbFIPmkiO9CcrqhXD5EicBFv
	 XQ2ESx2JtlNdQqLhO9rg/zHJUeb4FelZuowgJiMKXhmidf6f4twiBDxLMzWW31d/OY
	 L2r3SrxGKQnj3coC5O86xlgpRjfaHMtcX6s3eb+1vTPPhlJwfCIMActHbrPNoIPMxV
	 mCdLXu+NYab4eCD5ee75djlIDNwjCfrvEf/2b3T16c4afBRyoYKx+jXHOfo3YwrBEJ
	 vFcpwHqtmWadA==
Subject:
 Re: [PATCH mptcp-net v3 07/19] mptcp: forbid fallback when queuing an MP_JOIN
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 27 Dec 2026 07:11:03 +0000
Message-ID: <179835546362.3131.14840033432803487119@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-7-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-7-1a7bf2a84b41@kernel.org>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (2) · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] At this commit, the protection added in mptcp_finish_join()
  (net/mptcp/protocol.c) can be undone by mptcp_disconnect() while the…
- [Medium] At this commit, the new rejection path for an owned msk in
  mptcp_finish_join() (net/mptcp/protocol.c) can call…

Pre-existing issues:
- [High] At this commit, flushing a queued MP_JOIN subflow overwrites an
  active DSS mapping.
- [High] At this commit, msk teardown does not drain msk->join_list, so
  an MP_JOIN subflow queued by mptcp_finish_join() just before the msk…
- [Low] The fallback_lock comment in struct mptcp_sock
  (net/mptcp/protocol.h:390-393) says the lock protects 'fallback,…

--

mptcp: forbid fallback when queuing an MP_JOIN

This commit clears allow_infinite_fallback as soon as a passive MP_JOIN
subflow is queued on join_list while the MPTCP socket is owned by the user,
instead of waiting for the socket to be released. It also rejects the subflow
at that point if the msk is no longer established or if new subflows are not
allowed.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index e1f8da8fbf7ff..7d9415937f7c5 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -4367,14 +4367,24 @@ bool mptcp_finish_join(struct sock *ssk)
>  			mptcp_sock_check_graft(parent, ssk);
>  		}
>  	} else {
> -		sock_hold(ssk);
> -		list_add_tail(&subflow->node, &msk->join_list);
> -		__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);
> +		/* its data can be received before flushing the join list */
> +		spin_lock_bh(&msk->fallback_lock);
> +		ret = inet_sk_state_load(parent) == TCP_ESTABLISHED &&
> +		      msk->allow_subflows;

[Severity: Medium]
Can this new rejection in mptcp_finish_join() trigger the extra_subflows
warning if it races with mptcp_disconnect()?

Before this patch, the owned branch never set ret to false, so it could not
reach mptcp_pm_close_subflow(). Now this sequence looks possible:

softirq, mptcp_finish_join()
    mptcp_pm_allow_new_subflow()
        pm->extra_subflows++;

lock owner, mptcp_disconnect()
    mptcp_set_state(sk, TCP_CLOSE);
    mptcp_pm_data_reset()
        memset(&pm->reset, 0, sizeof(pm->reset));

softirq, mptcp_finish_join()
    ret = false, as the msk is owned and no longer TCP_ESTABLISHED
    mptcp_pm_close_subflow()

The last step then finds the counter at 0 in net/mptcp/protocol.h:

__mptcp_pm_close_subflow() {
	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
    ...
}

The notes below the commit message mention this case, and it appears to be
resolved later in the series by "mptcp: pm: tolerate extra_subflows reset on
disconnect". Should that patch come before this one, so that the warning is
not reachable in between?

[Severity: Low]
This isn't a bug introduced by this patch, but the comment describing
fallback_lock in struct mptcp_sock (net/mptcp/protocol.h) refers to a field
that does not exist:

	spinlock_t	fallback_lock;	/* protects fallback,
					 * allow_infinite_fallback and
					 * allow_join
					 */

The new code here reads allow_subflows under this lock. Should the comment
say allow_subflows instead of allow_join?

> +		if (ret)
> +			msk->allow_infinite_fallback = false;
> +		spin_unlock_bh(&msk->fallback_lock);

[Severity: High]
Can mptcp_disconnect() undo this while the MP_JOIN subflow is still on
join_list?

If the lock owner is about to run mptcp_disconnect() when the subflow is
queued, mptcp_destroy_common() only walks conn_list and leaves the queued ssk
alone. The fallback is then allowed again, and the pending flush is dropped:

net/mptcp/protocol.c:mptcp_disconnect() {
    ...
	mptcp_destroy_common(msk);
    ...
	msk->allow_subflows = true;
	msk->allow_infinite_fallback = true;
    ...
	msk->cb_flags = 0;
    ...
}

The ssk stays established and attached to the msk. If the peer then sends
data with a bad checksum on it, mptcp_subflow_fail() in net/mptcp/subflow.c
passes the allow_infinite_fallback check and reaches:

	/* graceful failure can happen only on the MPC subflow */
	if (WARN_ON_ONCE(ssk != READ_ONCE(msk->first)))
		return false;

Data without DSS could similarly make the msk fall back to TCP.

This appears to be resolved later in the series by "mptcp: close the subflows
from the join list". Would it make sense to mention in the commit message
that the disconnect case is still open at this point?

>  
> -		/* In case of later failures, __mptcp_flush_join_list() will
> -		 * properly orphan the ssk via mptcp_close_ssk().
> -		 */
> -		mptcp_sock_check_graft(parent, ssk);
> +		if (ret) {
> +			sock_hold(ssk);
> +			list_add_tail(&subflow->node, &msk->join_list);

[Severity: High]
This is a pre-existing issue, but can the ssk reference taken here be leaked
if the msk is torn down right after the subflow is queued?

mptcp_destroy_common() in net/mptcp/protocol.c only closes the conn_list
entries, and leaves join_list to a later flush:

	/* join list will be eventually flushed (with rst) at sock lock release time */
	mptcp_for_each_subflow_safe(msk, subflow, tmp)
		__mptcp_close_ssk(sk, mptcp_subflow_tcp_sock(subflow), subflow, 0);

With close() on an established msk with unread data, the msk moves directly
to TCP_CLOSE:

release_sock()
    mptcp_release_cb()
        __mptcp_flush_join_list()
            __mptcp_finish_join() returns false
            mptcp_subflow_reset(ssk)
                mptcp_schedule_work()

mptcp_schedule_work() returns false in TCP_CLOSE, so the worker that should
close the ssk is not scheduled and nothing drops the reference.

With mptcp_disconnect(), cb_flags is set to 0 after mptcp_destroy_common(),
so the pending MPTCP_FLUSH_JOIN_LIST is lost and the ssk is not even reset.

Both cases appear to be resolved later in the series by "mptcp: close the
subflows from the join list".

> +			__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);

[Severity: High]
This isn't a bug introduced by this patch, but can the deferred flush
overwrite a DSS mapping that is already in use on the queued subflow?

As the new comment says, data can be received before the join list is flushed.
If only the first part of a mapping has been received by then,
get_mapping_status() has already stored map_seq and set map_valid.

When the msk is released, __mptcp_flush_join_list()->__mptcp_finish_join()
calls mptcp_subflow_joined() in net/mptcp/protocol.c, which does not check
map_valid:

	mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);

Would the rest of the mapping then be given a wrong data sequence number?

A segment repeating the DSS would also no longer match this check in
get_mapping_status() (net/mptcp/subflow.c), which can end up returning
MAPPING_INVALID and resetting the subflow:

	if (subflow->map_valid) {
		/* Allow replacing only with an identical map */
		if (subflow->map_seq == map_seq &&
    ...

This appears to be resolved by the next patch in the series, "mptcp: keep
mapping when flushing the join list".

> +
> +			/* In case of later failures, __mptcp_flush_join_list()
> +			 * will properly orphan the ssk via mptcp_close_ssk().
> +			 */
> +			mptcp_sock_check_graft(parent, ssk);
> +		}
>  	}
>  	mptcp_data_unlock(parent);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41%40kernel.org
