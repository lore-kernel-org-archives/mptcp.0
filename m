Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944469;
	b=uvuxqOJftL+7KZpaRlYUOrhJ3/2dMU4WUZOdBR/aDvs9G7uqo3JDgc91ulPaq0CVxp2Q
	 QV7wLG/nrx9kQPvw1oOBJ2M0vh8WRfQM9A9kPKBrMfj3jXEmbXQU6OIwh6XhipJSH0BGW
	 Xa5ymI5YTt3zKYsZEMB3OAwfNJHWLQoeJuywiEWSSY9zK5Vj7m+Zk+DlIEuabdQY4Wn2c
	 QmlLenJ5H585Glnw4W1xp22f+7LYxSO3DUhW+XrGO21gH1r3wlU0qahMIPkJ2ZbsLpJF9
	 gcz5+zyWu+FWDQeR/I7etFhaDXqBGR5+2qsMYLMScghvBS0NwoMCKKtDT4gEWvVAKyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944469;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KF50NsFINCcxFKMuEkmLZlvKi47W5FZ6Iz3hiX3Mono=;
	b=aqPQeoYnkW2PFSzLJT38PO/WWazteq1+n9r55JurUt/NuV9raU56Iv/PH+a+WiE18TRN
	 RYZPNZNYIX5MV3ds+ybagiKCD9Nbzbt8fj2F4K2o9p9YqYxbCQCvKfEX2pVsb3wQQgp35
	 am6ZUhJ8+EbeDoI5gFO3R0tVvO7hUnVvDTgotHHhcvKqTHNQDbt8wLAwd/hKT7rZFEMNN
	 folT5f3Jxw9ISFIbjCUMY7qm647cILWgP5/uS45gpxGXDTCeCISxs/neOMsOPwfeoITR/
	 wxKMVkQCKxYWxu9gKymCMhr6EKi3/2r3UJa4x4TDtBIkg27hmc1HeLHX3+6i/hUA8TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oxMK/7P8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51C0606A688
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 13:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxMK/7P8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABE171F000DA;
	Tue, 22 Dec 2026 13:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944468;
	bh=KF50NsFINCcxFKMuEkmLZlvKi47W5FZ6Iz3hiX3Mono=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oxMK/7P8cDNHNyTsmt38tYGBzxNEyeshuLXRZI4mUufgwBcG3EbMZUn2ka64Gm17E
	 HraxaIRZ0lKhAFtvohbWY8ySbaVggljj/fqItnLoEtESKmZNmLCsINdVKyEoHfWSAt
	 jOXzniporilB1FkcPGoujaahdNkFuAHO74dVlFC+y+GQTx19OPWrG7veM79s0vcuR5
	 Hjh6dMc4vQJgEpXKRnqPQ2yzXuvw/xItuhnlM5JGWU0vmJSBJcq+bwUrYXK1gPQBbk
	 VmGMZtcLr7ktLKauTMWREPpE1SMOnqtdGJBan7D43ChM0bDq5RGqmUtVaaRUb/idN7
	 kNwW7AY8WiiKg==
Message-ID: <sashiko-outbox-284334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net 01/13] mptcp: don't release the listener's
 context twice
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-1-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
 <20261222-mptcp-cmason-fixes-extract1-v1-1-1869f51c504b@kernel.org>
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
Date: Tue, 22 Dec 2026 13:01:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mptcp: late subflow_ulp_fallback() in subflow_syn_recv_sock()
  corrupts af_ops
--

commit 3f58e339a6b6bb4f9227bb6e1ad60cefe3056d16
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: don't release the listener's context twice

This commit detects when a newly cloned child subflow still points to the
closing listener's context in subflow_syn_recv_sock() and falls it back to
plain TCP instead of dropping the listener's context a second time.  It
also avoids overwriting sk_prot in mptcp_subflow_ops_undo_override() when
the protocol ops were not overridden.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 0352a7ea8960f..1f95dc268d11b 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -937,6 +937,12 @@ static struct sock *subflow_syn_recv_sock(const stru=
ct sock *sk,
>  	if (child && *own_req) {
>  		struct mptcp_subflow_context *ctx =3D mptcp_subflow_ctx(child);
> =20
> +		/* ULP not cloned: the listener has just been closed */
> +		if (unlikely(ctx =3D=3D listener)) {
> +			subflow_ulp_fallback(child, listener);
> +			ctx =3D NULL;
> +		}
> +
>  		tcp_rsk(req)->drop_req =3D false;
> =20
>  		if (!subflow_child_get_net(child)) {

[Severity: High]
Can calling subflow_ulp_fallback() here still corrupt child->icsk_af_ops
on a dual-stack IPv6 listener?

When a dual-stack AF_INET6 listener closes, tcp_cleanup_ulp() clears
icsk_ulp_ops and schedules listener for kfree_rcu(), but leaves
icsk_ulp_data pointing to listener and is_mptcp set.  A child cloned
during this window skips inet_clone_ulp(), so tcp_v6_mapped_child_init()
still sees sk_is_mptcp(newsk) and calls mptcpv6_handle_mapped(),
overwriting the shared listener->icsk_af_ops with &ipv6_mapped:

CPU0 (v4-mapped ACK)              CPU1 (native IPv6 ACK)
subflow_syn_recv_sock()
  tcp_v6_syn_recv_sock()
    tcp_v4_syn_recv_sock()
      tcp_v6_mapped_child_init()
        mptcpv6_handle_mapped()
          listener->icsk_af_ops =3D &ipv6_mapped  <-- mutates shared ctx
                                  subflow_syn_recv_sock()
                                    tcp_v6_syn_recv_sock()
                                      ip6_dst_store(child, rt6)
                                    subflow_ulp_fallback(child, listener)
                                      child->icsk_af_ops =3D &ipv6_mapped
                                  inet_child_forget()
                                    tcp_disconnect()
                                      __ip_queue_xmit() <-- rt6 as rtable

When inet_csk_reqsk_queue_add() sees the closed listener and calls
inet_child_forget(), tcp_send_active_reset() runs through
ipv6_mapped.queue_xmit (__ip_queue_xmit()) on the native IPv6 child.  If
ip6_dst_check() returns the cached IPv6 dst, __ip_queue_xmit() casts
struct rt6_info * to struct rtable * and prepends an IPv4 header over
IPv6 flow state.

Even without that race, calling subflow_ulp_fallback(child, listener)
after syn_recv_sock() returns overwrites &ipv6_mapped on an IPv4-mapped
child with listener->icsk_af_ops (&ipv6_specific).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-cmas=
on-fixes-extract1-v1-0-1869f51c504b@kernel.org?part=3D1
