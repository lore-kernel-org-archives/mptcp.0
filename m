Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441291;
	b=ZYOpL315P5HdlG+P+i2b7ZlFIRHy2OwktMavgO+O9RIPh4uM9oLt4EQlQ0B49NhI11nW
	 ZzKPRP4w3lRqjkqKuH69Y1tNclUEubCRag1WzPs61rnSM3pQqTbRjWoZYehRwdSQtM7d/
	 VrbR+IgVvlgy8AEnWR1S/a6giFiGPwwdV+ZhaJeC2KO/1AqmSSU69X/sPppAcULw5qFEs
	 bGEK384WFmmyWYGK7H46BlMyRSHkOC0BQAT3XNdR3EvMQZhpWE2AN3IieItipbD1muhd3
	 n6vbcJTSEwyIdr1HGsgxUa8S6tF6AuGJolHAl4PER/2yv1oLAAo0qTPi7qUzxnwuEDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441291;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=b73Gyj26PiKKao5zO/JQSmZ0nygmAkzumAjr0mjGxo4=;
	b=oTKLUF58msVCA+YdV9vrLphgN5YrGhdvbRYzMV1Q6/UFAh+yi5WuR9pFnENAm2DnRAqB
	 a4+LyGJxx5/lPkUeAVKCWE0qH9ZRsksX9yRVTm9BYIrzO8QUmA+oDVr+pTp+ke3DexFD8
	 fAVzYmHF34rkXA8Zn8N0EG2oZnujsAL1YSQtEMOWaJKWhByhy+YTbNkCir/k2ZnRFKyfV
	 +GxvVxqT756VwLdAfRXK4Grb3lIVNgRnqeRsIJL+jseMUg3s/klrbyRARD3V7trcoaAX9
	 n6SyS7tilOzPYcXpyH4+xFrbnnybadsgOC6q0XdFkH1NPbxSnj7UlUfLKVUDG5+NFpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWuNwrLp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B905606A31D;
	Wed, 16 Dec 2026 17:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWuNwrLp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 817D81F00936;
	Wed, 16 Dec 2026 17:14:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441291;
	bh=b73Gyj26PiKKao5zO/JQSmZ0nygmAkzumAjr0mjGxo4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NWuNwrLpuJwAwrYR1sn3PE20S5Qc/7wOpIc4HaTev3GVwRrh7YN80GrCAxVdbRlMf
	 HHA9tX6TibhJ3vHaoEBE2KqMk068Qe9FcFDdruAMhUR1UNPe3xrS5feHBX+2SZEtT6
	 TVTBy9rHsykdd7Jw1Z93pq7cd3s9s9KTVQ4r1WYYCD/hGzYNEPY06Pi6O2XR8kXBnf
	 2BER78REDwamusLjBEZhZ22Cl7Q1oSfamY2jR9Nb0KTCSNcuXXHWawYVv41e9FJTJ0
	 gF1FJ6yiXsAKVqanchPu8iVTHjUni3rLyThbJFAS3unHOtKSkRYAr6foMWC4hEHrKw
	 /+L9+pBW9XLmw==
Subject: Re: [PATCH net 9/9] mptcp: continue the last mapping after a fallback
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dcaratti@redhat.com, cpaasch@openai.com, fw@strlen.de,
 dmytro@shytyi.net, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 mason@kernel.org, stable@vger.kernel.org
Date: Wed, 16 Dec 2026 17:14:50 +0000
Message-ID: <179744129009.3136.8002242400937033710@kernel.org>
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-9-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-9-39063154cdfb@kernel.org>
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

- [Medium] After this patch, if only the receiver falls back, data the
  peer resends at the MPTCP level is delivered to the application again…

--

mptcp: continue the last mapping after a fallback

This patch adds dsn_base and dsn_end to the subflow context to track the
peer's last DSS mapping. After a fallback, the dummy mapping then continues
from that mapping instead of from iasn. It also makes mptcp_try_fallback()
fail while the peer's last mapping ends below dsn_end, so the subflow is
reset.

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 550aed4f2c590..a3136c9965dca 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h

[ ... ]

> @@ -1350,6 +1353,10 @@ static inline bool mptcp_try_fallback(struct sock *ssk, int fb_mib)
>  
>  	msk = mptcp_sk(sk);
>  
> +	/* the peer might still be resending old data */
> +	if (subflow->map_old && !__mptcp_check_fallback(msk))
> +		return false;
> +
>  	/* queued old data would be sent without mapping after a fallback */
>  	if (subflow->old_data_pending && !__mptcp_check_fallback(msk))
>  		return false;
> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 712e23d2d7a52..85695fe00cc38 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c

[ ... ]

> @@ -1439,6 +1441,17 @@ static bool mptcp_subflow_fail(struct mptcp_sock *msk, struct sock *ssk)
>  	return true;
>  }
>  
> +/* Fallback: dummy maps go on from the last valid one, unless it is old */
> +static void subflow_update_dsn_base(struct mptcp_subflow_context *subflow)
> +{
> +	u32 end = subflow->map_seq + subflow->map_data_len;
> +
> +	subflow->dsn_base = subflow->map_seq - subflow->map_subflow_seq + 1;
> +	subflow->map_old = before(end, subflow->dsn_end);
> +	if (!subflow->map_old)
> +		subflow->dsn_end = end;
> +}
> +

[ ... ]

> @@ -1533,9 +1549,8 @@ static bool subflow_check_data_avail(struct sock *ssk)
>  	subflow->map_data_len = skb->len;
>  	subflow->map_subflow_seq = TCP_SKB_CB(skb)->seq - subflow->ssn_offset;
>  	subflow->map_seq = __mptcp_expand_seq(subflow->map_seq,
> -					      subflow->iasn +
> -					      TCP_SKB_CB(skb)->seq -
> -					      subflow->ssn_offset - 1);
> +					      subflow->dsn_base +
> +					      subflow->map_subflow_seq - 1);

[Severity: Medium]

If only the receiver falls back, can this deliver resent data to the
application a second time, as new in-order data?

Once the msk has fallen back, get_mapping_status() returns before it looks
at the skb's DSS mapping:

net/mptcp/subflow.c:get_mapping_status() {
    ...
	if (mptcp_check_fallback(ssk))
		return MAPPING_DUMMY;
    ...
}

dsn_base now follows the peer's last mapping, so the dummy DSN computed
here is exactly msk->ack_seq. The peer is still using MPTCP. If it resends
old data at a new SSN after this point, that data lands at ack_seq and
__mptcp_move_skb() takes it in order. That would put a duplicated chunk in
the stream and shift every later byte.

The new map_old check in mptcp_try_fallback() does not seem to cover two
cases:

- The old data arrives after the fallback. map_old is only updated in
  subflow_update_dsn_base() when a DSS mapping is received, so it is never
  re-evaluated.

- The old data is itself the first segment whose DSS was stripped. map_old
  then still describes the previous mapping, which was new data. It is 0,
  so the fallback goes through.

For example: a probe at SSN 1001 / DSN iasn + 999, then new data, then an
MPTCP-level reinjection whose DSS is stripped. Before this patch, the dummy
DSN came out one byte too high, so the data went to the out-of-order queue
and the reader stalled. With this patch, it is placed at ack_seq and
delivered as a duplicate.

The commit message mentions this remaining case and relies on the sender
reset added by 2bf5f1f400fa. That check in mptcp_sendmsg_frag() is:

	if (unlikely(before64(data_seq, msk->snd_nxt) &&
		     !test_bit(MPTCP_JOINED, &msk->flags) &&
		     after(tcp_sk(ssk)->snd_una, subflow->opt_ack_seq))) {

It only fires for resends decided after the receiver has started acking
without MPTCP options.

Would a reinjection already queued while the receiver was still sending DSS
acks get past this check? If so, even between two Linux hosts one chunk
could be duplicated before the reset. Older Linux senders and other
implementations might never reset at all.

A smaller point on the trailers: the commit message relies on 2bf5f1f400fa
for the Linux-to-Linux behavior, but the Cc: stable line has no
prerequisite note. 2bf5f1f400fa is already upstream and carries Cc: stable.
Its Fixes target, 119d51e225fe, is older than 2834f8edd74d, so stable trees
taking this patch should normally have it already. Would it still be worth
noting the dependency next to Cc: stable?

>  	WRITE_ONCE(subflow->data_avail, true);
>  	return true;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb%40kernel.org
