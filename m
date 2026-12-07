Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632184;
	b=5PfwPaGfNhGpbmzFcVFCRm5inm4XnlhjntayO8Sfkwidh42cxkjAmyGsYcLeuk6urSBm
	 qaEFAU4miTYhhkf+ACKxamU9xqyaYIRxcJYXT81QWPH7/3k/SpPEHldURo97BpKJx2rty
	 PQ9sFrPiLFTNmQcCi0Ga3+63qttkqtujI8dePNcTmcAPOhNU/SV3OmlciDYmq3nlyrtyS
	 Qpg3PTGMyYm0glCgFgtvLwbj2t7vE/k6NHH9Z12HDGaD1o5Bv7QB44Sxyg3Hjg6I2t2kW
	 CF142CpV8je8/DUXYsJzptqxce6ZWemXBJe1An2zjdOCkpHngXe6Gwnqo/b9aGdiR3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ftKAnBCXbbM0FmDZ/qT933AnaHUA2j5kh9apzAVXU10=;
	b=bzF6mSNgZbhj3OZ/yMtHk/kR0QRYduUfRpwjcitBmS5FuZcp+YTYByvILi6E5hRBx+zK
	 FtCDL9y3GpLTsWUqeqTYQyFhfVAhir0B6V+dkyAszDKS3RmuUgt+BQ24n73cQA8mZ8UF6
	 Iivg3C6CRJBwT/tznHOSfEw+8Txw+PZhRUpXnLrlh1V9VxuYsUdypIzrZ6hcZvFMznvZe
	 gob24lG/fO3PT2nZA32v1XyFHUvzEVMhBnqXpe3Sn7e9JvFR9pl/mF6Lt5ExMa2X4SREZ
	 +H/FnNN6lGGzaUCPidX7DMjFfWBD32UpXO/eBmJDYMxqlBnSJFRiA+/IpMk34X7aihw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXfJWND7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF91606A31F
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 08:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXfJWND7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B8AB1F00936;
	Mon,  7 Dec 2026 08:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632183;
	bh=ftKAnBCXbbM0FmDZ/qT933AnaHUA2j5kh9apzAVXU10=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aXfJWND7Ap4MotKs1pjXyN/2Ee3VJa+Zza2+259gSxb4GavWIuNz9X/3F5BgsV8Bp
	 uRhfvspxXLHQe6NBFeTiSr3YNrxbPN2JQz3S4LJ5QCsdPOZtR1THga7tfb1cENRsGu
	 amsjp+rcfWmg+gzpGgScUocK/BiOlqbCkoUdnfzfmiKTiARITpXOJlt0zAxh44pyky
	 R2tkjESb3n0CGXR3XifgFJjUClo01LbjPrzebNDe3A7GHiIRq0CZZa6XhcTrYcOkH2
	 f753mbCMqWZMfFjeAYqxQ1k60Aq+Xiod6Pc448qXhQjfyNbW00jju1C2iec+dBBbMJ
	 dKq73zu7ST0UA==
Message-ID: <sashiko-outbox-253567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v31 6/6] mptcp: sync mptcp skb cb layout with
 tcp one
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <bb1734d213e2a59ddaf5f80127c4ecd11905181e.1796629227.git.geliang@kernel.org>
References: <cover.1796629227.git.geliang@kernel.org>
 <bb1734d213e2a59ddaf5f80127c4ecd11905181e.1796629227.git.geliang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:29:43 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: inaccurate commit message and mptcp_init_skb() comment
--

commit f471bfc071e9b8dd9b1ede8eb86c1d0f88285e6f
Author: Paolo Abeni <pabeni@redhat.com>

> mptcp: sync mptcp skb cb layout with tcp one
>
> The MPTCP protocol uses a significantly different CB layout WRT TCP, as it
> includes different information and uses 64 bits for the sequence numbers.
>
> The CB layout changes map_seq and end_seq from u64 to u32, adds a new
> map_seq64 field to track the full 64-bit DSN, and aligns the existing fla=
gs
> field with TCP's tcp_flags offset. Add a build time check to ensure the CB
> layout matches TCP's layout for the three shared fields: map_seq, end_seq,
> and flags.
>
> The 32-bit sequence numbers are safe because the relative distances remain
> small. For OFO queue skbs, sequence numbers are validated against
> rcv_wnd_sent in mptcp_data_queue_ofo(), bounded by the TCP-scaled receive
> window. For receive queue skbs, no window check is performed, but the
> unsigned offset calculations in __mptcp_recvmsg_mskq() and mptcp_recv_skb=
()
> are safe because copied_seq always falls inside or at the edge of the head
> skb. This ensures that 32-bit arithmetic (comparisons and subtractions)
> produces correct results even when 64-bit values cross the 2^32 boundary.
>
> map_seq64 is computed as mptcp_subflow_get_mapped_dsn() in mptcp_init_skb=
()
> minus offset, and map_seq is the lower 32 bits.
>
> The receive path now uses 32-bit before()/after() helpers for most sequen=
ce
> comparisons, while map_seq64 is used for window validation and coalescing
> checks. __mptcp_try_coalesce() gains a map_seq64 contiguity check to ensu=
re
> skbs are truly adjacent in the 64-bit DSN space.
>
> Co-developed-by: Geliang Tang <geliang@kernel.org>
> Signed-off-by: Geliang Tang <geliang@kernel.org>
> Signed-off-by: Paolo Abeni <pabeni@redhat.com>

[Severity: Low]
Does the last paragraph of the commit message match the actual diff?

No sequence comparisons are converted to 32-bit here: __mptcp_move_skb(),
__mptcp_ofo_queue(), and mptcp_post_data_fin() still use before64() and
after64(), while __mptcp_recvmsg_mskq() and mptcp_recv_skb() already used
32-bit before().

Likewise, __mptcp_try_coalesce() already checked 64-bit contiguity when
map_seq was a u64, and only switches the field name to map_seq64.  The
changelog also omits why struct mptcp_skb_cb needs to match
struct tcp_skb_cb.

[ ... ]

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 3df7f22231119..7d7418c852c79 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -431,10 +431,11 @@ static void mptcp_init_skb(struct sock *ssk, struct=
 sk_buff *skb, int offset,
> =20
>  	/* the skb map_seq accounts for the skb offset:
>  	 * mptcp_subflow_get_mapped_dsn() is based on the current tp->copied_seq
> -	 * value
> +	 * value; note that end seq number is only available in 32bits format.
>  	 */
> -	MPTCP_SKB_CB(skb)->map_seq =3D mptcp_subflow_get_mapped_dsn(subflow) -
> -				     offset;
> +	MPTCP_SKB_CB(skb)->map_seq64 =3D mptcp_subflow_get_mapped_dsn(subflow) -
> +				       offset;
> +	MPTCP_SKB_CB(skb)->map_seq =3D (u32)MPTCP_SKB_CB(skb)->map_seq64;
>  	MPTCP_SKB_CB(skb)->end_seq =3D MPTCP_SKB_CB(skb)->map_seq + copy_len;
>  	MPTCP_SKB_CB(skb)->flags =3D offset ? MPTCP_SKB_CB_F_OFFSET : 0;
>  	MPTCP_SKB_CB(skb)->has_rxtstamp =3D has_rxtstamp;

[Severity: Low]
Is this comment in mptcp_init_skb() accurate?  mptcp_end_seq() still
provides the full 64-bit end DSN via map_seq64 + skb->len, and
MPTCP_SKB_CB(skb)->end_seq holds map_seq + copy_len rather than the true
end sequence number when offset is non-zero.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796629227.gi=
t.geliang@kernel.org?part=3D6
