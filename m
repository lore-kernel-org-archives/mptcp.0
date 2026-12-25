Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198694;
	b=LCuB2FYM6gpwWyekiJ0ep98DBaGpJhEt2ZMNCX4olByM5TUE9TdZKbrF0ESwboYMgWpu
	 79TRCNvtWVqXS0vyWqm4P3ZHXYwR1smmjbIHqrp4dRx5x+ZLBPDlQSZtCxUn+l+cXMhAV
	 Ep5jxNKX8Q99u80DFpqj8cVXN+m4cs4AmBrqDQpDfbDIsfMgU0RsvgyahqryN6xM8naY+
	 b8ELOB9BsVh0U5C3yHeOkpWPJ8INBPd52jHxa4v23Bj4RscEbHT5AniMJNcDmOhDCBnWb
	 ubghuA1BRqsx27Fnup/H8s8xFe4b5Z0rED1PmZRzuObKkzwtY3gOGsXT2lnp/vr3Guw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198694;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dAclKx9Vimh3wivZdkaIqLE+bJu/zorJ3YO2x69DDaI=;
	b=kx9l4F4MvdD3kcE91zn8lzs0Xj3YoovajuiJ9oBi6dUM1PJhuD40EPO+t+habphF256n
	 uZhEYlh5nOXaSkyB8641cLrcqnv3vHY5MzTWH+weBo791Fqznv/JTurmFCQEoBDMnI+je
	 2Xnzfe55WHSTETOlNz53zR0UXwCtEEO+4ja2A27Lfu6Blrnk/3lDY3FEuoqIGrU3CES3C
	 F3O1XBfeNStmJFUf9h9xOa1GvFf9+9zAn0FPbj6K3eFXjU/X8POMix6+69Osw1+oXOkdo
	 7XBWFxk1bnUj4vg3of+bmFb9jkjGY4HJrajQ9/lLJGEpQhi5fcW862yMowW+zjzncWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFDA0IcD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1697606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 11:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFDA0IcD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 752581F000DE;
	Fri, 25 Dec 2026 11:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198694;
	bh=dAclKx9Vimh3wivZdkaIqLE+bJu/zorJ3YO2x69DDaI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mFDA0IcDJbmCJmKBNAoYUMVgla7UKvtRGEwRAhUIWeKfrquTppnjMin+kbZtPSoCc
	 9gehx1fvcWRZ8adygbYamZWkXNCIBiFcyW8bRdynFAVV1qkDBxGSH7XCw7IanGi+GH
	 3zZJYwhFYG0QKACDYZRkGGM7fs0+sRA0WoYkR1EGYTYdNAHMzwt4baVBiUQx3Jqcip
	 /y3sGkV0EbCqkBMSEJ06cSn2v19iwtkFavZdw8o+Z0RapFZ72pMixYlc6ata0i6cjy
	 Mb/FbcgCyDlsMI7GkdSLHBSc06+d2flxj4cMflsCv8ufuvjuLGA1a7vUj9+L8719ET
	 qf+Qqh0JybaUw==
Subject: Re: [PATCH mptcp-net v2 09/16] mptcp: close subflows closed while in
 the join list
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 25 Dec 2026 11:38:14 +0000
Message-ID: <179819869402.3131.888226294014573724@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-9-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-9-92406df01764@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix does not cover the case where the worker itself moves
  the MPTCP socket to TCP_CLOSE before the join list is flushed.

--

mptcp: close subflows closed while in the join list

A passive MP_JOIN subflow queued on the join list while the MPTCP socket is
owned can be closed before the list is flushed, and the worker can consume
the close event without seeing it. This patch schedules the worker again from
__mptcp_flush_join_list() when a flushed subflow is already closed, or when
it is refused.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 72fb5433a44fb..de1897928a2bb 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -1128,8 +1129,14 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
>  		list_move_tail(&subflow->node, &msk->conn_list);
>  		if (!__mptcp_finish_join(msk, ssk))
>  			mptcp_subflow_reset(ssk);
> +		if ((1 << ssk->sk_state) & (TCPF_CLOSE | TCPF_CLOSE_WAIT))
> +			closed = true;
>  		unlock_sock_fast(ssk, slow);
>  	}
> +
> +	/* the close event might have been consumed while it was queued */
> +	if (closed && !test_and_set_bit(MPTCP_WORK_CLOSE_SUBFLOW, &msk->flags))
> +		mptcp_schedule_work(sk);

[Severity: High]
Does this cover the case where the worker itself moves the msk to TCP_CLOSE
before the join list is flushed?

The recovery in __mptcp_flush_join_list() relies on mptcp_schedule_work(),
which does nothing for a closed msk:

net/mptcp/protocol.c:mptcp_schedule_work() {
	if (inet_sk_state_load(sk) == TCP_CLOSE)
		return false;
    ...
}

Can the following sequence happen with a pending MP_FASTCLOSE?

mptcp_worker()
  lock_sock(sk)                    msk is still TCP_ESTABLISHED

    the last ACK of a passive MP_JOIN is received on another CPU: the msk
    is owned, so mptcp_finish_join() queues the subflow on join_list

  mptcp_check_fastclose()
    resets the subflows from conn_list only
    mptcp_set_state(sk, TCP_CLOSE)
    set_bit(MPTCP_WORK_CLOSE_SUBFLOW, &msk->flags)

  test_and_clear_bit(MPTCP_WORK_CLOSE_SUBFLOW, &msk->flags)
    __mptcp_close_subflow()        walks conn_list only

  release_sock(sk)
    mptcp_release_cb()
      __mptcp_flush_join_list()
        __mptcp_finish_join()      returns false, msk not established
        mptcp_subflow_reset()
        mptcp_schedule_work()      returns false, msk is TCP_CLOSE

If the application still owns the socket, SOCK_DEAD is not set, and the
worker does not call __mptcp_destroy_sock() either.

Would the refused subflow then stay on conn_list, and still be counted in
pm.extra_subflows, until the application closes or disconnects the socket?
The stale count would be visible in MPTCP_INFO, via mptcp_diag_fill_info() in
net/mptcp/sockopt.c.

This looks like the symptom described in the commit message, which also says
that the refused case is handled:

    To fix this, schedule the worker again when such a subflow is added, as
    done when a subflow is closed, but also when it is refused: the reset is
    then skipped.

Removing the state check from mptcp_schedule_work() would not be enough on
its own, because mptcp_worker() exits before looking at the close bit:

net/mptcp/protocol.c:mptcp_worker() {
    ...
	state = sk->sk_state;
	if (unlikely((1 << state) & (TCPF_CLOSE | TCPF_LISTEN)))
		goto unlock;
    ...
}

Could the subflows refused in this state be closed in another way?

>  }
>  
>  static bool mptcp_rtx_timer_pending(struct sock *sk)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764%40kernel.org
