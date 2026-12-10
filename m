Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886664;
	b=k6D9wxbI/iLujDHTmotQB4tyO9p2ONFiD0Mg5MY0kOuL/eUe2F9RsQgBe1J6dBdDSv+7
	 igSYBMCiT+EIjXyD+rzw6KddQn7fTiBTaXCjBg/yacMmDkBNIgXVH2sEKRCtNQLSbj4r4
	 8HC05tzdWxzir3SFUUwabg6h+oz9441XHjaOLoIm8HEgaiNiFgpVBM5xLCW/11Em+g2xU
	 OjnKEonMt9UAcnuZJEBWTZVvukDKo+FKflz6WjLkWwLYfB9psTZF55y0eYJvts0zcxD/D
	 MEI2XCCgBprU6Bv9W5nl5K625biJXrl48xIYlN4ju8tv979Y00CVPfRLPyvJuPT/Q1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886664;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0U10qXP1RtP3jfjhRiOyLXpZNRS8oQ1B7dG3YT2fNF8=;
	b=OShcr7qq6wLm0yYryYjtdpDelzS4AHldLmuMPrlbDC3rmi021F8/fY9J/qwQ4MY1TIu5
	 OAOQ9Czs28PErRioQFVJCoGrDrO6YpFu4V+GbfNG4GW9r6iD+1M4UcG+7SZ4Yb8meQgWu
	 heT+XjgaYfQFriiTWsqmUR9x1yKNyCyePgyrE0A/mTC7QcwSDJWMWmm2LaJxJNJIaVpl1
	 0taVKEzJAD4gLs6TBczlu8o3gHqsbtKXCPZViSqX8KZGyzw3p3tpZtyxJ5GHkDvHRBHom
	 cxORipIhkMvGD91Hp77YSV7W4pgWgiFaZeFjCXa58n6+Yn60j5JYTjWR5NR7XplWJ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A67N0LQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A48D606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 07:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A67N0LQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E210B1F00936;
	Thu, 10 Dec 2026 07:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886663;
	bh=0U10qXP1RtP3jfjhRiOyLXpZNRS8oQ1B7dG3YT2fNF8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=A67N0LQWOhFrBTTbL31xlc2IM+bVX2qaA2Kbfj74yQlHcJGQFCrRGPnuJeh9MMCHE
	 0OJ3GnKLbuTpbOsbdHERhTAYW+KtkZvnpX3jr508UaX6b3ijWterGx1hjdMiLUBxLM
	 qMD0G/aJbrxTbUDw7ZSVLzP7+etOUhKIR919hFrtYdzod9RP/UGjiERUR7yPHdg52T
	 uptxY5Oh3KpX0pQxRVyQMrIKTgfixe+kMVMKgMem6L6qNCRdUy3a6s5TgEwuMj1UJw
	 3Yydu3tNp7UdrxkIU0ElX+ZngqE8voz0JI/UqaUEEsKHBQZ2kD8hjUl+tLAZIAKJqQ
	 GQYcv1OufANAQ==
Message-ID: <sashiko-outbox-260379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v16 04/12] mptcp: add MSG_ZEROCOPY support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <e7bc30074a6f6e27fb7e08c9d383ce09c98f803d.1796884991.git.tanggeliang@kylinos.cn>
References: <cover.1796884991.git.tanggeliang@kylinos.cn>
 <e7bc30074a6f6e27fb7e08c9d383ce09c98f803d.1796884991.git.tanggeliang@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:11:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: large zerocopy dfrags bypass sk_sndbuf and subflow
  burst limits
- [Medium] mptcp: per-4KB dfrag alloc and ubuf refcount overhead in
  MSG_ZEROCOPY
--

commit 7caf982786690714d1a5793200a1821c3db66f26
Author: Geliang Tang <geliang@kernel.org>

mptcp: add MSG_ZEROCOPY support

This commit adds MSG_ZEROCOPY support to MPTCP sockets by pinning user
pages into newly allocated mptcp_data_frag entries with ubuf_info
references and attaching them to subflow skbs with skb_zcopy_set().

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 21c518e3248df..ff4922f1b144c 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -2113,28 +2177,139 @@ static void mptcp_rps_record_subflows(const stru=
ct mptcp_sock *msk)
>  	}
>  }
> =20
> +static ssize_t mptcp_sendmsg_zerocopy_iter(struct sock *sk, struct msghd=
r *msg,
> +					   struct ubuf_info *ubuf,
> +					   u32 copy_limit)
> +{

[ ... ]

> +	pg_len =3D iov_iter_get_pages2(&msg->msg_iter, pages,
> +				     copy_limit, MAX_SKB_FRAGS, &pg_off);

[Severity: Medium]
Should the zerocopy dfrag size be capped against the remaining sk_sndbuf
and MPTCP_SEND_BURST_SIZE?

With default notsent_lowat, mptcp_send_limit() returns UINT_MAX whenever
sk_wmem_queued < sk_sndbuf.  When backed by a large folio (especially on
64 KB-page kernels), a single dfrag can span up to MAX_SKB_FRAGS *
PAGE_SIZE (over 1 MB), overshooting sk_sndbuf.

Because __subflow_push_pending() pushes an entire dfrag before rechecking
msk->snd_burst or sk_stream_memory_free(ssk), and mptcp_sendmsg_frag()
skips tcp_wmem_schedule() for pure zerocopy, one dfrag can dump ~17 full
GSO skbs onto a single subflow and skew multi-subflow scheduling.

On retransmission, __mptcp_push_retrans() also holds msk->fallback_lock
with BH disabled across the whole dfrag, extending BH-off stalls when DSS
checksumming is enabled.

[ ... ]

> +		while (left && i < nr && pages[i] =3D=3D pages[i - 1] + 1 &&
> +		       page_folio(pages[i]) =3D=3D folio) {
> +			add =3D min_t(size_t, left, PAGE_SIZE);
> +			chunk +=3D add;
> +			left -=3D add;
> +			run_pages++;
> +			i++;
> +		}
> +
> +		dfrag =3D kzalloc_obj(*dfrag, GFP_KERNEL_ACCOUNT);
> +		if (!dfrag)
> +			goto err;

[ ... ]

> +		sk_mem_charge(sk, dfrag->overhead);
> +		net_zcopy_get(ubuf);

[Severity: Medium]
Can the per-page dfrag allocation and ubuf refcounting here erode the CPU
savings of MSG_ZEROCOPY on order-0 4 KB pages?

When send buffers are backed by standard order-0 pages rather than large
folios, each page is its own folio so run_pages is always 1.  Every 4 KB
page then incurs a GFP_KERNEL_ACCOUNT slab allocation and an atomic
net_zcopy_get(ubuf).

__subflow_push_pending() also runs a full mptcp_sendmsg_frag() and
mptcp_set_timeout() iteration per dfrag (16 iterations per 64 KB GSO skb
vs. 2 on the 32 KB page_frag copy path).

On ACK reception, ack_update_msk() -> __mptcp_clean_una() -> dfrag_clear()
then executes per-page net_zcopy_put() and cross-CPU kfree(dfrag) while
holding sk->sk_lock.slock in softirq, adding spinlock hold time and
uarg->refcnt contention across sender, RX softirq, and TX completion CPUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796884991.gi=
t.tanggeliang@kylinos.cn?part=3D4
