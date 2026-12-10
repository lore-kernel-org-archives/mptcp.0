Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908766;
	b=fhqTiHd65wano3zBSyHlcEa+zIDDZGgmhfaf8WNvm9+URmnioiiaGStbDVSEvZ3+4ONa
	 xWuXz0K5J9NymvXqsbKKhmnL57BY34fgk787oj7Byhlyp4tOsWYIRtvL9defkue6GOrHZ
	 DsTSFWdxMRCd+Q3g6KwojwfK97TOPbhFEEVrrCHZL1BP10mH4XGSlamamVtb8b/dMtjnT
	 8LU5MGz6/NAUA4i7A4BI6Mcj6q4of8xSUlR2IM2r9pHUO5HjbJdPxtMQ9ExPdIwi0KCsK
	 /R2fKWKK9hl8E3Q7ej45cZ3TTCAl5NZq+708tLVtsJBlDIZLJq8li0MTtspHX8IG9Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908766;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2fNGBv3Bj1jcYEqML9s5pzExtJC2PW9NX0ouz6zzggE=;
	b=pGlM6U/Swxdl9OdRju2t5zIJSKHLhJuu8/NmqMjiZqPXzpUXYp0qZMD8lpPWHv3sMwFh
	 X+fMgTcm3psahiq931g4vM6Q4gUJl9ccVCXsWQFA8JLh+OL77HpL0QvN/5uM+LaW+7jry
	 Sq1A2jRd1J33s3i2RgOoSXYUCvlOPU0uVvdeUBqPU2soNRnmflu4VvDWK6MM1vNpgwPhN
	 XifJJ6TGgym9UZ1dTlPzWUVKfPd1m5hoztNHVhYY6YDrTs0YXPrP/1G6u20SipRHwkz5x
	 sRovsdmsZ+8jhDo1biG6dBFF7SA9HgesxQf6i9r6dmLkWV2RGU6EP4GEXDMV4zeUFCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEpZHLAs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F296E606A33B;
	Thu, 10 Dec 2026 13:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEpZHLAs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E19701F00A20;
	Thu, 10 Dec 2026 13:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908765;
	bh=2fNGBv3Bj1jcYEqML9s5pzExtJC2PW9NX0ouz6zzggE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hEpZHLAs2rVnMCPw2ekqfNFhHfT6LA3TD/XrmtqEomxBzqV4m7WoyCm0tFr+Uc+At
	 yNhSy54O2hsNRQMuGLMtpeQY1HC3UO5XsoYyIgTR05RoTs/lbzHlP4XgpibC9+hWzl
	 ZGmfUNhLTMfRBHdAPM+8pwq+zaR5WE3WYFlEyBRPtwzSqVG8TPX4/Y418GxLJaSagS
	 4G8QVlh6y5rXDU985HZXzrG4AKO3dDXX5eP5rc8ux3cv2sbgsHwz6k0UXWaRAYtSDk
	 i+gzM5PtQ647kEZHKw6CYAomAbX1QRtVt/PzatCkAoZ02xXfz70iNeJKCBHIFUUzvq
	 Wim1UDBab7dMw==
Subject: Re: [PATCH net 3/9] mptcp: start close timeout on initial sf shutdown
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 stable@vger.kernel.org
Date: Thu, 10 Dec 2026 13:19:24 +0000
Message-ID: <179690876447.3148.12867329067626167338@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-3-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-3-60e7d20d3bb6@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In net/mptcp/protocol.c, the new else-if branch in
  __mptcp_close_ssk() works around the missed 'all subflows closed'…

--

mptcp: start close timeout on initial sf shutdown

The initial subflow can be shut down without reaching TCP_CLOSE and still
stay in the connection list. In that case the "all subflows closed" check
in __mptcp_close_ssk() misses it, and mptcp_close_ssk() ignores the
subflow when it closes later. This patch adds a branch that starts the
close timeout when that shut down initial subflow is the only one left.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 5493f8ec7f317..79fcebefcea53 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -2756,6 +2756,14 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
>  		} else {
>  			mptcp_start_tout_timer(sk);
>  		}
> +	} else if (list_is_singular(&msk->conn_list) && msk->first &&
> +		   mptcp_subflow_ctx(msk->first)->closing &&
> +		   !inet_csk(sk)->icsk_mtup.probe_timestamp &&
> +		   sk->sk_state != TCP_CLOSE) {
> +		/* The initial subflow has only been shut down, and its later
> +		 * close will be ignored: start the close timeout now.
> +		 */
> +		mptcp_start_tout_timer(sk);

[Severity: Medium]
This branch always calls mptcp_start_tout_timer(), whatever the msk
state. Does that match what the existing check just above does once the
first subflow reaches TCP_CLOSE?

net/mptcp/protocol.c:__mptcp_close_ssk() {
    ...
	/* Catch every 'all subflows closed' scenario, including peers silently
	 * closing them, e.g. due to timeout.
	 * For established sockets, allow an additional timeout before closing,
	 * as the protocol can still create more subflows.
	 */
	if (list_is_singular(&msk->conn_list) && msk->first &&
	    inet_sk_state_load(msk->first) == TCP_CLOSE) {
		if (sock_flag(sk, SOCK_DEAD)) {
			...
			mptcp_schedule_work(sk);
		} else if (sk->sk_state != TCP_ESTABLISHED ||
			   msk->in_accept_queue) {
			mptcp_set_state(sk, TCP_CLOSE);
			WRITE_ONCE(sk->sk_shutdown,
				   sk->sk_shutdown | SEND_SHUTDOWN);
			mptcp_close_wake_up(sk);
		} else {
			mptcp_start_tout_timer(sk);
		}
    ...
}

When the shut down first subflow later reaches TCP_CLOSE,
__mptcp_close_subflow() calls mptcp_close_ssk(). That function still
returns early:

net/mptcp/protocol.c:mptcp_close_ssk() {
    ...
	if (subflow->close_event_done || READ_ONCE(subflow->local_id) < 0)
		return;
    ...
}

So the state-dependent handling above never runs for this subflow.

For a non-orphan msk that is not TCP_ESTABLISHED (CLOSE_WAIT, FIN_WAIT1/2,
LAST_ACK, CLOSING), or that is still in_accept_queue, the existing check
would move the msk to TCP_CLOSE and wake waiters right away. With this
patch, wouldn't such a socket instead stay open with blocked send() and
recv() for the full close_timeout (TCP_TIMEWAIT_LEN by default, or
net.mptcp.close_timeout), and then be torn down by the worker through
mptcp_do_fastclose()?

One way this could happen: the msk is in CLOSE_WAIT after the peer's
DATA_FIN, and the initial subflow is still established. The peer then
sends RM_ADDR for id 0, or a local PM removes the subflow:

net/mptcp/pm.c:mptcp_pm_rm_addr_or_subflow() {
    ...
			mptcp_subflow_shutdown(sk, ssk, how);
			removed |= subflow->request_join;

			/* the following takes care of updating the subflows counter */
			mptcp_close_ssk(sk, ssk, subflow);
    ...
}

dispose_it is false for msk->first, so __mptcp_subflow_disconnect() only
shuts the subflow down. The new branch then arms the timeout, and the
subflow's later TCP_CLOSE transition is ignored.

The timeout also now starts when the subflow is shut down, not when it
reaches TCP_CLOSE.

Orphans are not helped either. __mptcp_close() has already started their
timeout, so the !probe_timestamp condition skips the new branch. Won't
they keep waiting for the timeout instead of being scheduled for
immediate destruction, as the existing check would do?

The commit message says the existing check "missed" this subflow, but
that check still does not see it after this patch. Would it be better to
let the existing check run when this subflow reaches TCP_CLOSE, without
emitting SUB_CLOSED again? That would keep the documented per-state
behaviour and also cover the ESTABLISHED case.

>  	}
>  }
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6%40kernel.org
