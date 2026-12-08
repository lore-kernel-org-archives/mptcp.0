Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765432;
	b=dE9LS9v8rDvdasU6uBH28Hkm1I62qYR2iy007rVzg4SPI+KoUyTvrMKLJR2uzHdKyULf
	 +uFHZkOvKK7hDqfutllZqzmKmD2qZDsOOpzTRGBaBHz77KUkwSeR/Gfc+KEIAPVliZo2g
	 JUXZOKgXRXJDhy3ilXft1NJ4NCEyev7nLh2wcSgeKfSoRi417sUVpuh9NTOXe6PrLFrRY
	 K8Iqd4Wo+yrTA0fZ/+Gk5wapWFHLIwVBPXjXHOfhRNlt4BC/VN9IZBgqz/UfaYV6CgqoN
	 QNEmJBjyAvTS5WUS5Y0kHiuJGHoLLWHHYgXcYC3FC6BRDQxXXiIC1uyVqfg+X3rz+CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765432;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gAV0kCYELBHOfqqncpZ14YPOvaxdJe+b0vZdYEspWEk=;
	b=ku3eHA4vnnh9Wm6Ew8vYRUeKjjIUxHKHQA3JOD+fIuC2eW+eIowqErRwQ3rsPO9lxkx9
	 blt2YbSfJ590RUuBxbikukj5B/kbn+Az7APVrOlA7Z3SUzo8+94iawloYn0b5+OJ3QmEk
	 S1pqCVlFpf3zD/W0WgL3FPIDvYOc357cxhjQYeJocYb7kBbhdayBPEbqy8mvhUIV6AHEP
	 SpsEw9/A72682OqBWKWr4zSTPaqK/OFODyQgLjSysf/Efzcpz2j+cGmwspM+DvW7BuVHN
	 UFg1pIUDPcGzVnatXUSUzp+UHUFwSkpu2APuviix73XGw+n9affYTZXc31a3JBgNEAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UN9UQkI9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E332606A33E
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 21:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UN9UQkI9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44B581F00A1C;
	Tue,  8 Dec 2026 21:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765432;
	bh=gAV0kCYELBHOfqqncpZ14YPOvaxdJe+b0vZdYEspWEk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UN9UQkI9SjjpUJtJqbVI6MKrSR/pyQQy3hqNS2rR68kFoRTTEZWYZbmwi8+BDrd5E
	 hYGcmlM0AahnDC293uvDhRF1RTHK6JDT2RVGHcy4QCiI7dkHavgY2KEe6bOYRbzDDn
	 zfqqivltmDiekhYERd3Ud5v2GGJJYshkR8Wu5KiaYtCxRyGijysb3nPNN8x0dpJkp7
	 uyVNN3NoYTUK6UKF0tvSCB3KcyKXtbzmEBuSKNFr9sr0b+UvNSe//DKKIT4hYZ/ue4
	 C5shm7Ei9zVB05TKfV6vZ92q0Et85ir/VSTUyg+OZ/et3RtzUkbqR7kKg8S6BLJLcV
	 mzir1O4JVtDdw==
Subject:
 Re: [PATCH mptcp-next v31 6/6] mptcp: sync mptcp skb cb layout with tcp one
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Tue, 08 Dec 2026 21:30:31 +0000
Message-ID: <179676543182.3145.438292557966517315@kernel.org>
In-Reply-To: <bb1734d213e2a59ddaf5f80127c4ecd11905181e.1796629227.git.geliang@kernel.org>
References: <bb1734d213e2a59ddaf5f80127c4ecd11905181e.1796629227.git.geliang@kernel.org>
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

- [Low] Two sentences in the commit message describe behaviour changes
  that the diff does not make.
- [Low] The commit message does not say why the MPTCP skb CB must match
  TCP's layout for seq/end_seq/tcp_flags.

--

mptcp: sync mptcp skb cb layout with tcp one

This commit shrinks map_seq and end_seq in struct mptcp_skb_cb to u32 so
they line up with tcp_skb_cb seq and end_seq. It also moves flags to the
tcp_flags offset and adds a u64 map_seq64 field to hold the full 64-bit
DSN. Build time checks for the shared fields are added in
mptcp_proto_init(), and the receive path helpers now use map_seq64 where
the 64-bit value is needed.

> The receive path now uses 32-bit before()/after() helpers for most sequence
> comparisons, while map_seq64 is used for window validation and coalescing
> checks. __mptcp_try_coalesce() gains a map_seq64 contiguity check to ensure
> skbs are truly adjacent in the 64-bit DSN space.

[Severity: Low]
This isn't a bug, but do these two sentences match what the diff does?

Before this patch, struct mptcp_skb_cb already had a u64 map_seq, and
__mptcp_try_coalesce() already compared the full 64-bit value:

	if (MPTCP_SKB_CB(from)->map_seq != mptcp_end_seq(to) ||

The patch only renames the field to map_seq64, so it doesn't look like a
new contiguity check is added.

The only before() calls the patch touches are in __mptcp_recvmsg_mskq()
and mptcp_recv_skb(). Both already compared against
(u32)MPTCP_SKB_CB(skb)->map_seq, and the patch just drops the cast.

The other receive path ordering checks still use before64()/after64() on
64-bit DSNs. Examples are mptcp_data_queue_ofo(), mptcp_post_data_fin(),
__mptcp_move_skb() and __mptcp_ofo_queue():

	if (after64(mptcp_map_seq(skb), ack_seq))

The message also doesn't mention the __mptcp_ofo_queue() rework. That
rework copies msk->ack_seq into a local ack_seq at the top of each loop
iteration and changes the pr_debug(). It looks behaviour-neutral, because
nothing in the iteration modifies msk->ack_seq before the final
WRITE_ONCE().

Could the commit message be updated to describe what the diff actually
changes?

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 3df7f22231119..7d7418c852c79 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -5233,11 +5234,23 @@ static int mptcp_napi_poll(struct napi_struct *napi, int budget)
>  	return work_done;
>  }
>  
> +#define CHK_CB_FIELD(mptcp_field, tcp_field)	\
> +	({					\
> +		BUILD_BUG_ON(offsetof(struct mptcp_skb_cb, mptcp_field) !=    \
> +			     offsetof(struct tcp_skb_cb, tcp_field));	      \
> +		BUILD_BUG_ON(offsetofend(struct mptcp_skb_cb, mptcp_field) != \
> +			     offsetofend(struct tcp_skb_cb, tcp_field));      \
> +	})
> +
>  void __init mptcp_proto_init(void)
>  {
>  	struct mptcp_delegated_action *delegated;
>  	int cpu;
>  
> +	CHK_CB_FIELD(map_seq, seq);
> +	CHK_CB_FIELD(end_seq, end_seq);
> +	CHK_CB_FIELD(flags, tcp_flags);
> +

[Severity: Low]
Which code needs the msk level skb cb to match TCP's layout for seq,
end_seq and tcp_flags?

After this patch, nothing in the tree seems to read an msk level skb
through TCP_SKB_CB():

- The TCP_SKB_CB() reads in __mptcp_move_skbs_from_subflow() act on
  subflow skbs, before mptcp_init_skb() rewrites the cb.
- mptcp_read_sock()->tcp_splice_data_recv() does not read the cb.

The patch also stores the DSN twice (u32 map_seq and u64 map_seq64) and
adds a u32 unused padding field. That only seems useful if later code
reads these skbs through TCP_SKB_CB().

The previous patch ("mptcp: remove CB offset field") says it makes the
next patch possible. This is the last patch of the series, though, so
the user of the new layout isn't visible here. Could the commit message
name it?

Knowing the user would show whether these three asserts are enough. With
the new layout, map_seq takes bytes 0-3, end_seq 4-7, unused 8-11,
flags 12-13, has_rxtstamp byte 14 and map_seq64 bytes 16-23.

So MPTCP's has_rxtstamp at byte 14 overlaps tcp_skb_cb::sacked. TCP's
has_rxtstamp bit is in byte 16, which is the first byte of map_seq64.
TCP's ack_seq at offset 20 also falls inside map_seq64.

Would a future TCP helper that reads TCP_SKB_CB(skb)->has_rxtstamp or
ack_seq on an msk skb end up reading bits of map_seq64?

>  	mptcp_prot.h.hashinfo = tcp_prot.h.hashinfo;
>  
>  	if (percpu_counter_init(&mptcp_sockets_allocated, 0, GFP_KERNEL))

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796629227.git.geliang%40kernel.org
