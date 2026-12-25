Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798202318;
	b=E5hHm4ePVpXXS7C/U7fj+jR8HxesyYr46hFC8UFQ4OSdQ/3WBOtez3PchvzE452q1Rde
	 GZpiprzRwv3zxnN6UVZ1DZDWOOqmhay2HrL950CfNiZYXGuPrvD7mHPHho3iSCSNQDWR8
	 w5Eb2cD+8Yy3Is1YOVKpIFRL7ptW2Zbau3jdGWzenrzSWQdnQpGCTSt8JaTpOLPVScD1B
	 iIY/OhJfiTn7RWLxNV9O/Bbrpg3BiVXlDSNQZQytOdzo86AcCSwYF7+vKRWXSzcyLf3nH
	 0IlDNixyO7CdX/ZBj0nuFlgRJ+i2Rl2FMIrPhmqUFUap12/iYFdystWdu/+KuzRpVsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798202318;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SE12csiFC/YZ6S9oeyldxhuwIlvsfRgpgMYBqXXcCZw=;
	b=5edW0PlyTLCNtXpf3LK/dkAIJlepnzn53wbdi7BF7wS9eAuCeQyKYY6R/PHc2dvopUAc
	 ncpjp3vqqk4Rgz+NtYFm5zLC7gqtbNCMkc8nlqZXyarauFtWyJmx/p//YXQbzaJYx9XKD
	 OFAC0MIcRVkpKG76MbrURUGr9wgwjDpzrpEzap260N8IkHtaEnJd3su3SP7YU+tMhvabz
	 mEyeerRrG7cZyU5oRHtKO19yuoHlKhQbsKItsMXRBUH2Kzb9Mw5j4741uU8X08cCPaYA3
	 5b7BFoGWUALqjTiJWwr2OD32wpBVgEmJ/wt0g+KREKR5m3fnE1vZGMbW1Vfc/3liiVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mricZ0np;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4A5606A683
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mricZ0np
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6859E1F000D9;
	Fri, 25 Dec 2026 12:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798202318;
	bh=SE12csiFC/YZ6S9oeyldxhuwIlvsfRgpgMYBqXXcCZw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mricZ0npEze+lkklnPiq/iWU0zICLXlmllIcxFjbXde6pUpnFe6C1wJxgBGt6GL46
	 iMFShzq9G9rp5pCVUm4D6cuFV+MtNt0qwhMCNrVsJ8f69svj/IK2teyn5KElEfIRAM
	 vZ/Mqzv4bHY3D+CSvPOSPK2FdBXoUUjKb6LBLX3o6en9LVZVGkb72u/y9rBbs9pmmM
	 0oIlaNphDgKxxHwjTFo1ZOfeaHl4LH9jB2yNte+V1sHj4kYkSrGCXD3o3AsKo7LqsO
	 75TRzeQS0cx7RevYWsN0133scfiEBwLoPi9IG9Ie0I3KSAWydm0T4/sLBbUJbUR2SU
	 2m3IXVhoC5beA==
Message-ID: <sashiko-outbox-288242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v3 12/19] mptcp: don't pass unmapped data
 before a reset
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-12-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
 <20261225-mptcp-cmason-fixes-extract1-v3-12-1a7bf2a84b41@kernel.org>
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
Date: Fri, 25 Dec 2026 12:38:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: __mptcp_move_skbs_from_subflow() drains TCP_CLOSE subflow
  after reset
--

commit d01afae1ebaa4dd62c400791dc271930d9ad0809
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: don't pass unmapped data before a reset

This commit checks for DSS corruption before passing the skb to the MPTCP
socket, drops the skb if fallback is refused, and refuses fallback when the
unmapped data is out of order.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index db4f31f8ffed2..af757fec53a27 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -843,6 +844,21 @@ static bool __mptcp_move_skbs_from_subflow(struct mp=
tcp_sock *msk,
>  			size_t len =3D skb->len - offset;
> =20
>  			mptcp_init_skb(ssk, skb, offset, len);
> +			seq +=3D len;
> +
> +			if (unlikely(map_remaining < len)) {
> +				bool ooo =3D own_msk &&
> +					   after64(MPTCP_SKB_CB(skb)->map_seq,
> +						   msk->ack_seq);
> +
> +				DEBUG_NET_WARN_ON_ONCE(1);
> +				mptcp_dss_corruption(msk, ssk, ooo);
> +				/* reset: don't pass unmapped data */
> +				if (!__mptcp_check_fallback(msk)) {
> +					kfree_skb(skb);
> +					goto next;
> +				}
> +			}

[Severity: Low]
Can jumping to next: after mptcp_dss_corruption() continue draining
ssk->sk_receive_queue when ssk is already in TCP_CLOSE?

mptcp_subflow_reset() returns early on TCP_CLOSE without setting
subflow->resetting or purging ssk->sk_receive_queue.  This happens after
mptcp_shutdown_subflows() moves ssk to TCP_FIN_WAIT1/TCP_FIN_WAIT2 without
setting subflow->closing while the fd stays open.

If the peer sends an out-of-order FIN segment followed by an in-order
DSS-corrupted segment, tcp_ofo_queue() -> tcp_fin() -> tcp_done() sets
TCP_CLOSE and calls subflow_state_change() -> mptcp_data_ready() with both
skbs still queued.

On the next iteration, if the first skb was dropped only because ooo was
true, msk->out_of_order_queue stays empty, so a second skb hitting
MAPPING_NODSS or MAPPING_INVALID in subflow_check_data_avail() can succeed
in mptcp_try_fallback() after the reset was counted and the skb dropped.

If the second skb matches msk->ack_seq instead, __mptcp_move_skb() queues
it on sk->sk_receive_queue, where mptcp_recvmsg() delivers it via
__mptcp_recvmsg_mskq() before checking SOCK_DONE or TCP_CLOSE.

Should this purge ssk->sk_receive_queue and break out of the loop on reset
instead of jumping to next:?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-mptcp-cmas=
on-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org?part=3D12
