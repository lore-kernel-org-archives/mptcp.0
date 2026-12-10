Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905801;
	b=29DNOUq4ZVsPIjUn25eGAgFqK/yaqRWDXiI0MR9MjL4EbcRoUUiulNisErYZ62t1c8wA
	 hcwykxDiXqMj6FhV0lRD/wP7XTP8JXMU95+wGNnlIqdiwtNBNaz6WLaR38e9V8OqG5sBm
	 G7vWMK48vcYGOPULpDuA8ptB0QUGXm0H2sTDEpdYlFNxJi/KMWWeoEBkZRaPqjhEAzj3h
	 NcgrNWnR0Iq3s5Wke8gShjSmLg4JefD98LYDIpb2kPX5f/RChajWy5D7nmdjcG4PI7HEq
	 MQOYkvbm9epGzWpr4828yn4DPMtsJiMv38lzLg0xaN14a4fhM/n6dWRfF0XZrAyJXEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905801;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fZgKJFyvF85cFUNhMc0RV3X3pXFVDOVbmXCjJEO+sZg=;
	b=P6K3FUNhwOJk3V9Ar4X6uotrALBGiYYOcPlbkCorEWEdNL3loL0oceeRkGzVcsJ7G1px
	 WjiAzZfvHa8XZomhdTNMHF4BP9LplBCgShdFlWIgY3PzyDOgzkllPdnEFuECA+ikXWgfg
	 jC4FN38GEVxpwvPwYDcIRIEeSyAv9cqmI/TV5oXjNoMV5muuOAQSak9xAVH9kDBl47WB/
	 AQQtql0sLW0AmKa7y4j/trW4zlJa570API9jGVmI/xnAY/NLOayLJAdQvgZPSzr8jxCZ9
	 B4kirF9OoJuOFStfcf2McboVq0Bu/aWmm2fii2LFsJUmP1kTmgW0EDjsJU7OJDfyaOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gc9q3zh7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96E4606A325
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 12:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gc9q3zh7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 726F41F00A18;
	Thu, 10 Dec 2026 12:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905800;
	bh=fZgKJFyvF85cFUNhMc0RV3X3pXFVDOVbmXCjJEO+sZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gc9q3zh7l1vVdnv2SfvsjPaQO6CumVpcrLtfUj0Tw1O+T6y1OA5SrbCYls3/8PBUl
	 eW2S6NCeirHVvT6bs68eQeV/VIzODU05jBkGuUdMOan2iGQmyNnE+si8FqJPjq5D1B
	 RJT6VLQI7yqqe5slBeOPYDRvPgobiQNM90hSdA/J7sHW63PUSQIPH6IuvB3YQZODqB
	 OpGw2GO8moXViLCQyAYSVDbSNTLbmsPwQFG3Nbuq8Lha6McDkBzNeqEuk/wD5ASkNs
	 EoouvX49sHsHpEoeHsTObMg/gVDikbFxLGCz1LcCUnCvE6CdW7FpcgU/1cudZRiSQK
	 lwRi5KcBU24nQ==
Message-ID: <sashiko-outbox-261042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 7/9] mptcp: do not fallback while old data is in
 flight
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-7-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
 <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-7-60e7d20d3bb6@kernel.org>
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
Date: Thu, 10 Dec 2026 12:29:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mptcp: fallback after old_data_pending clears stalls receiver
  permanently
- [Medium] mptcp: 32-bit seq wraparound clears old_data_pending on old
  ACK
--

commit 8a0d5ce6943c7491003a4ab03f1680e27f5843ee
Author: Chris Mason <mason@kernel.org>

mptcp: do not fallback while old data is in flight

This commit tracks when mptcp_sendmsg_frag() queues bytes mapped below
snd_nxt on a subflow and blocks TCP fallback until those bytes are
acknowledged with a non-infinite DSS.  It also delays sending an
infinite mapping until the flag clears and skips data below snd_nxt
after a fallback.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 617358ff7f990..0c3a6aff74791 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c
> @@ -1324,6 +1324,12 @@ bool mptcp_incoming_options(struct sock *sk, struc=
t sk_buff *skb)
>  			return true;
>  	}
> =20
> +	/* DSS acking the old data, not an infinite map: no peer fallback */
> +	if (unlikely(subflow->old_data_pending) &&
> +	    !(mp_opt.use_map && !mp_opt.data_len) &&
> +	    !before(TCP_SKB_CB(skb)->ack_seq, subflow->old_data_end))
> +		subflow->old_data_pending =3D 0;

[Severity: High]
Can re-enabling fallback after old_data_pending clears permanently stall
the receiver?

When mptcp_sendmsg_frag() queues a zero-window probe or reinjects K bytes
below msk->snd_nxt, tcp_sk(ssk)->write_seq advances by K while msk->snd_nxt
does not.  Every later byte at DSN D is sent at a TCP sequence number
permanently shifted by +K relative to the DSN stream.

On the receiver, mptcp_subflow_discard_data() drops those K bytes without
adjusting subflow->ssn_offset or subflow->iasn.  If the connection falls
back after old_data_pending clears (such as via the delayed infinite
mapping), subflow_check_data_avail() computes map_seq from TCP seq:

net/mptcp/subflow.c:subflow_check_data_avail() {
    ...
	subflow->map_seq =3D __mptcp_expand_seq(subflow->map_seq,
					      subflow->iasn +
					      TCP_SKB_CB(skb)->seq -
					      subflow->ssn_offset - 1);
    ...
}

That gives map_seq =3D D + K while msk->ack_seq is D, so __mptcp_move_skb()
queues every post-fallback skb into msk->out_of_order_queue forever and
recv() hangs without data or EOF.

Permanently clearing msk->allow_infinite_fallback when old data is queued
(as __mptcp_retrans() does) would avoid re-enabling an unsafe fallback.

[Severity: Medium]
Could an accepted old ACK wrap the 32-bit before() check and clear
old_data_pending early?

With sk_sndbuf above 1 GiB, unacked plus reinjected data can leave
subflow->old_data_end more than 1 GiB ahead of tcp_sk(sk)->snd_una.
tcp_ack() still accepts old ACKs up to tp->max_window (near 1 GiB) behind
snd_una and lets them reach mptcp_incoming_options().

When old_data_end - ack_seq reaches 2 GiB, signed 32-bit subtraction in
before() wraps and clears old_data_pending while old data is still in
flight, allowing a later fallback to deliver duplicate bytes.  Checking
!before(tcp_sk(sk)->snd_una, subflow->old_data_end) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-net-mptcp-=
misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org?part=3D7
