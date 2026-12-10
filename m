Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908771;
	b=PUBGpyC/sAGCQ1NtqEKb3RPC7Ye4QC+Ne1No8bR8uKNvgWD5a47JO0bbvJ0uL0mcvmCu
	 9JYVDbYNn2qRQx5ICB1SPIwEPVSH8u6lsXn/me5m1NwJEt4CT8xrd9SiQVErrZZ9leCZD
	 77yOY6afVB6PZZC3v5W1A4TXJPe1Ud3rgkAylJkj5isjjfZKvj+KLuXWr3BJBQDyGH5+b
	 eTxHWBpelH20e/yqzCYdWeydBwGlMFoSkx6kN1biBVuUuHZosl1ch+yGNd9mtgyd/s7nE
	 rTPFHvI1dBdZu3tb73q38fhpYW42dmCiwbcm8oYXufYImgnx5LTGep6kRTNyXlL8qJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908771;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=haIDQIaJMxEwfipsVZ4karHtCW9RNxbkT8IW/U23Pg0=;
	b=yL5sr15vu6ZfQoZrfLrnYPU1EJlIpxUHyekiEYyGu81C0PNDU72w7R9Cp3GKHP/KQW5x
	 xsUpBIuRN30KjzV65mCkYb9+TGAvddP4JVeG0xGxO5jJKRbvkyt339n/1wYazdVQ8MHGU
	 8h8kpmDGcHw/iBccWLHNI9Cmue+9nR+3aKQSqRc6mo638SGPovVXziEZtNCO3KCnVz88B
	 60+Abgj77qufqYt4U/ESWZwpHBPS8bDRbiqzm9e9T3E1uRG6m/teaGOOVon29KT/e0LYr
	 4aHfpsIjcV+//faRIPpGlZgqSX36yE0b7Z6soWQ7FeT4Xs8GeSwNtvCL0H1WBC+pnhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B++DXvyS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32F8606A68A;
	Thu, 10 Dec 2026 13:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B++DXvyS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C6B31F00A1C;
	Thu, 10 Dec 2026 13:19:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908770;
	bh=haIDQIaJMxEwfipsVZ4karHtCW9RNxbkT8IW/U23Pg0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B++DXvySg3gKwkVyGhQEO/EfFEoZnhKDha1EhYvvM1D8GkGKUmZJJ6u34HjRii71+
	 ty/BpZr3pJZ2f7faX2/2EMSDntGR73U8VKJkrehwfPVI4vRjxwZNB19UNdidyrGdcu
	 zU5mq79BHstDpYoEvzSpX6p51oAhHnS63+b5pPamzcYyf8nT6s379b7SJJgu5bzg80
	 p71HgnvPta9qR6ffHKcMWTeUzomHduIUzpN9UZ6DoGVBZw3wMRbbOw6dNeU3uXah8p
	 YkBslRUpWeMTynhUx6L01/hrsUPj8QFzwcphU2VhPhPlEvjhgVe4Ic2Ftf9TiktsXo
	 k7V7x/HUQwVBw==
Subject:
 Re: [PATCH net 8/9] mptcp: stop resending data to a peer that fell back
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 stable@vger.kernel.org
Date: Thu, 10 Dec 2026 13:19:29 +0000
Message-ID: <179690876975.3148.14865925207520942706@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-8-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-8-60e7d20d3bb6@kernel.org>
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

- [Low] In net/ipv4/tcp_input.c, tcp_reset() calls
  mptcp_incoming_options() on an incoming RST and ignores the return…

--

mptcp: stop resending data to a peer that fell back

This patch resets an MPTCP subflow with MPTCP_RST_EMIDDLEBOX when
mptcp_sendmsg_frag() is about to queue more old data and only bare TCP ACKs
have acknowledged the old data queued so far. It also clears
old_data_pending on any MPTCP option, skips zero window probes while the
subflow rtx queue is not empty, and drops the segment in
mptcp_incoming_options() if the push triggered by its DATA_ACK resets the
subflow.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 0c3a6aff74791..7274ece00bfd1 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c

[ ... ]

> @@ -1350,6 +1350,10 @@ bool mptcp_incoming_options(struct sock *sk, struct sk_buff *skb)
>  		return true;
>  	}
>  
> +	/* the push from ack_update_msk() can reset the subflow */
> +	if (unlikely(sk->sk_state == TCP_CLOSE))
> +		return false;
> +
>  	mpext = skb_ext_add(skb, SKB_EXT_MPTCP);
>  	if (!mpext)
>  		return false;
> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index fe56f9359a517..24c8c68ee664f 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> +	/* old data acked without MPTCP opts: the peer may have fallen back */
> +	if (unlikely(before64(data_seq, msk->snd_nxt) &&
> +		     subflow->old_data_pending &&
> +		     !before(tcp_sk(ssk)->snd_una, subflow->old_data_end))) {
> +		tcp_remove_empty_skb(ssk);
> +		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_FALLBACKFAILED);
> +		subflow->reset_transient = 0;
> +		subflow->reset_reason = MPTCP_RST_EMIDDLEBOX;
> +		mptcp_subflow_reset(ssk);
> +		return -EAGAIN;
> +	}

[Severity: Low]

Can this new reset be reached while an incoming RST is still being
processed?

tcp_reset() calls mptcp_incoming_options() and ignores the return value:

net/ipv4/tcp_input.c:tcp_reset() {
    ...
	/* mptcp can't tell us to ignore reset pkts,
	 * so just ignore the return value of mptcp_incoming_options().
	 */
	if (sk_is_mptcp(sk))
		mptcp_incoming_options(sk, skb);
    ...
	case TCP_CLOSE:
		return;
    ...
}

If the RST carries a DSS with a DATA_ACK and msk->wnd_end is past
msk->snd_nxt, the push seems able to reach this block:

tcp_validate_incoming()
  tcp_reset()
    mptcp_incoming_options()
      ack_update_msk()
        __mptcp_check_push()
          __mptcp_subflow_push_pending()
            mptcp_sendmsg_frag()
              mptcp_subflow_reset()

This requires all of the following:

- the next data to push is old data, for example data reinjected by
  __mptcp_retransmit_pending_data()
- old_data_pending is set
- earlier bare ACKs have moved snd_una to or past old_data_end
- the ack_seq of the RST itself is below old_data_end, so the new clearing
  block at the top of mptcp_incoming_options() does not clear
  old_data_pending first

When that happens, MPTCP_RST_EMIDDLEBOX and 0 overwrite the reset_reason
and reset_transient that the peer just sent in its MP_RST. Those are the
values reported in subflow closed events.

MPTCP_MIB_FALLBACKFAILED is also bumped even though no fallback was
attempted. mptcp_send_active_reset_reason() then sends a RST in reply to
the peer's RST.

After that, tcp_reset() sees TCP_CLOSE and returns without calling
tcp_done_with_error(sk, ECONNRESET).

The new "return false" after the TCP_CLOSE check in
mptcp_incoming_options() has no effect on this path, because tcp_reset()
ignores the return value.

Only a non-Linux or crafted peer can trigger this, because Linux never puts
a DSS on a RST. The reset in mptcp_update_infinite_map() already allowed
the same thing, and this patch adds a second way to get there.

Later in the series this check becomes
!test_bit(MPTCP_JOINED, &msk->flags) && after(snd_una, opt_ack_seq). The
same trigger seems to remain there, because opt_ack_seq only advances when
the ack_seq of the RST is newer.

Should the push, or at least this reset, be skipped when
mptcp_incoming_options() is called from tcp_reset()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6%40kernel.org
