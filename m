Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343767;
	b=FzKVvaTdphIYKHfinZpbowMLzG/wYYZx9amT8RazjzyItMSWfZ5rtmr/BghjxEx+zd2d
	 Bpr7uZUPhIP5gSEJiGqKvKJdFMG1LyjhQ4ALcFSZ9xFeEwr3Jnn0KvzcSZ29qq8f7WqjQ
	 qqTW+wJn/fgTETa3pIFlniD03ZJVwp9aMacxykVWiZm8j0CpR4QRHhkYT4lu9HEw0TeTM
	 ApPgN59VMpmsbCmMp8ibDPv0aezehu+/DTNT0W/GPbI6Vl3ucZWk+bAbrbuGpaMqiYcc9
	 21ePf6lBYofpsaM3Cnu9HwcEV83f9VIYYd19ngNnlt+G0zPqlkCElzwpkrds+lPyK/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343767;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hH6/MTR5b27GfkqnDwhBSIToGw0W/Da5DtGqo8eVsnA=;
	b=fLyAwF1rD6fYnBolXED8LhFcmcDoPdlVhiFOMd7ZRXMMS58z7uT/yiKCPUr8OmKmKZCY
	 +zmpzARm9VvYjm5P7q1EvMUE0DWmRycP+wnLQwL64Ub7ap8b54SshktQBxd9gIxZUc6jr
	 FYppQrKdStRpdDlUxaXR1v015AAA+0Vg/1qtLhc7d611npxGqjCK3EBD8jBxsT405OvzR
	 dNarIx0CoR7is82zJbBMNO9+6kdWFOmxtUVzFQXwNI+VvyHwHXdE6R6dgKZjArNCQLanE
	 exzW0llnLdpHROEKm0aoH3xrPYAhQj9FYmt/8btOyY0k6NqIGm7d0id+KDnKPkVeRAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcJ1UbX+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7A5606A322
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 00:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcJ1UbX+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB35E1F00933;
	Fri,  4 Dec 2026 00:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343767;
	bh=hH6/MTR5b27GfkqnDwhBSIToGw0W/Da5DtGqo8eVsnA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jcJ1UbX+aoFqOaD/f+Lw2XBkz0Z3xacbxXaiFqyFvpTfNRcS0WFk65zNtIAdXbxhP
	 w2YMtk3TNdRvXYf8OMJ/bqaI4jsB03OS+eK343MW6qYnmtlVwHHGeo9zAXYuZd7tRu
	 bH6ukYCU0H+rtpTxfpUatpZgVJJPc4pbQeB8lVIEwW473gyU3at7MsJDlRAmmp5Xvb
	 h23jzzbcrRK75XwxnlgeV0n1s/dZafxckQ6KgCJ1jGqiTIfCgFEIjL0oIf2xg4nhg+
	 INwtdiChgRyTKydION6pY8LxWBOEVtNemn3anVzH8z31r189w6fpKf++e7nx2BtV09
	 Ya8lSjC9nMZNA==
Subject: Re: [PATCH mptcp-next v30 8/9] mptcp: remove CB offset field
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 04 Dec 2026 00:22:46 +0000
Message-ID: <179634376641.3143.9445183952086242115@kernel.org>
In-Reply-To: <9ee0b5ca5386556bb28b62fd72ef3efaf9ebf4c5.1796202728.git.tanggeliang@kylinos.cn>
References: <9ee0b5ca5386556bb28b62fd72ef3efaf9ebf4c5.1796202728.git.tanggeliang@kylinos.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit "mptcp: remove CB offset field" adds a new receive-
  path drop policy that its commit message never mentions.
- [Low] The patch title says the CB offset field is removed, but struct
  mptcp_skb_cb gets a new u16 'flags' field holding…

--

mptcp: remove CB offset field

This patch removes the per-skb offset field from the MPTCP control block.
A new msk-level copied_seq field now tracks the bytes already copied to
user space, much like TCP does. end_seq now stores map_seq + copy_len,
mptcp_dsn() and mptcp_end_dsn() are updated to compute the real DSNs,
and the out-of-window check in mptcp_data_queue_ofo() is extended.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 734d1891adacf..6e22389eb0ab3 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -168,7 +168,8 @@ static bool __mptcp_try_coalesce(struct sock *sk, struct sk_buff *to,
>  	int limit = READ_ONCE(sk->sk_rcvbuf);
>  
>  	if (MPTCP_SKB_CB(from)->map_seq != mptcp_end_dsn(to) ||
> -	    MPTCP_SKB_CB(from)->offset ||
> +	    (MPTCP_SKB_CB(from)->flags | MPTCP_SKB_CB(to)->flags) &
> +	     MPTCP_SKB_CB_F_OFFSET ||
>  	    ((to->len + from->len) > (limit >> 3)) ||
>  	    !skb_try_coalesce(to, from, fragstolen, delta))
>  		return false;

[Severity: Low]
This isn't a bug, but should the commit message cover this change?

Before this patch, only a 'from' skb with a non-zero offset blocked
coalescing. Now a 'to' skb carrying MPTCP_SKB_CB_F_OFFSET blocks it too.
A receive queue or OFO skb that started in the middle of a subflow skb
(offset != 0 in mptcp_init_skb()) can no longer take more data.

The new encoding seems to need this. mptcp_dsn() recovers the offset
from end_seq - map_seq, so copying from->end_seq into an offset 'to' skb
would lose it.

The commit message describes neither the new u16 flags field in struct
mptcp_skb_cb nor the narrower coalescing. The subject also says the
offset field is removed, but the patch adds a replacement flag in its
place.

The follow-up patch "mptcp: sync mptcp skb cb layout with tcp one"
explains why the flag is defined as TCPHDR_FLAGS_MASK + 1. Nothing in the
series documents the coalescing change.

[ ... ]

> @@ -455,9 +460,23 @@ void __mptcp_sync_rcv_sequence(struct sock *sk)
>  	if (!skb)
>  		return;
>  
> -	MPTCP_SKB_CB(skb)->map_seq = msk->tfo_iasn - skb->len +
> -				     MPTCP_SKB_CB(skb)->offset;
> -	MPTCP_SKB_CB(skb)->end_seq = msk->tfo_iasn;
> +	MPTCP_SKB_CB(skb)->map_seq = msk->tfo_iasn - skb->len;
> +	MPTCP_SKB_CB(skb)->end_seq = MPTCP_SKB_CB(skb)->map_seq + skb->len;
> +}
> +
> +static bool mptcp_post_data_fin(struct sock *sk, const struct sk_buff *skb)
> +{
> +	const struct mptcp_sock *msk = mptcp_sk(sk);
> +
> +	if ((READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) &&
> +	    ((1 << inet_sk_state_load(sk)) &
> +	     (TCPF_CLOSE_WAIT | TCPF_LAST_ACK | TCPF_CLOSING | TCPF_CLOSE)))
> +		return true;
> +	if (!READ_ONCE(msk->rcv_data_fin))
> +		return false;
> +
> +	smp_rmb(); /* pair with smp_wmb in mptcp_update_rcv_data_fin */
> +	return after64(mptcp_end_dsn(skb), READ_ONCE(msk->rcv_data_fin_seq));
>  }
>  
>  static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
> @@ -475,6 +494,11 @@ static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
>  	if (unlikely(msk->rcvd_dummy_seq))
>  		__mptcp_sync_rcv_sequence(sk);
>  
> +	if (unlikely(mptcp_post_data_fin(sk, skb))) {
> +		mptcp_drop(sk, skb);
> +		return false;
> +	}
> +

[Severity: Medium]
Is this new receive-path drop policy meant to be part of this patch? The
commit message doesn't mention it. It only says:

  "Overall this simplifies a bit the __mptcp_recvmsg_mskq() and the
  __mptcp_move_skb() code and will also make possible the next patch."

mptcp_post_data_fin() is now called from both __mptcp_move_skb() and
__mptcp_ofo_queue(). It frees any incoming skb when either of these holds:

  - RCV_SHUTDOWN is set and the msk is in CLOSE_WAIT, LAST_ACK, CLOSING
    or CLOSE
  - rcv_data_fin is pending and mptcp_end_dsn(skb) is after
    rcv_data_fin_seq

The parent commit has no such check. There, an in-order skb that crossed
or followed the DATA_FIN DSN was queued and advanced ack_seq. That could
stop the ack_seq == rcv_data_fin_seq test in mptcp_pending_data_fin()
from ever matching. It could also leave peer data readable after EOF once
the DATA_FIN had been consumed.

So is this a fix for an existing problem that a peer can trigger, or does
the new copied_seq scheme depend on it? With copied_seq, the +1 that
mptcp_check_data_fin() adds to ack_seq leaves a gap. The new
before(*seq, map_seq) branches in __mptcp_recvmsg_mskq() and
mptcp_recv_skb() would treat that gap as skippable.

Either way, could this be described in the commit message? Or could it be
split into its own patch with a Fixes: tag so it can be considered for
stable? The check is still present at the end of the series, after
"mptcp: sync mptcp skb cb layout with tcp one".

Also, these drops only bump sk_drops through mptcp_drop(). Should they
also increment an MPTCP MIB counter, as the DUPDATA, NODSSWINDOW and
RCVPRUNED drops next to them do?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796202728.git.tanggeliang%40kylinos.cn
