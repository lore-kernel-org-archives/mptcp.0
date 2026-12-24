Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089151;
	b=hhn7mUwbCDuV3c3pkbcs2/wkDpeSLJLA0i6UN3e7nY6SWfwfeAhMHNLJp7mTMMEzpTr4
	 gstNXhDDUCKGys5Nd39vZrkfWORg8STlmKRglqzew8N63W4M5BHKj3VDt0YPBIuNUozeZ
	 3mJrfW4YSIszmIBAF4GeSAnH6mCZX60N/+FeMkshAvjSePrwkD5m4RhOZ60FssBUyml0q
	 /IG0SNkht7IGa2dOSNaKwh6aJ4FMR23Luwfq9L57CO34DbHYe2VKncPpBiG7v5Fx2sZSI
	 UxTVfchE97jwn8gqhd5f8xk68nh8b4D1tDBDUi4p6uUuI+/yLFvOUGvP0319+gmq0ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089151;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gV8Kx2h/N2mSZ0zZy2olg5xHZ1qI0Lj+bT9YQQChmRw=;
	b=eLaezcd28+cK1Ii6Z/S3u5GxHMe2EPGtP/8O0tUtKibY7mTHrKHKQr62JIMf3DsMw49g
	 gnKgpJDFthCo+6kADit9Go1B0lbnyOMibm1/SkB7eSaRH0OuoUysVJ1wKOtimcmdzRlAg
	 +7Scwci6QWiToqTfKJF5UdLYy9aj+9cufkiMNy/biMfaiMabOpse/Rz90m0RCD+gP1XvD
	 AtjoU+5z5H24QsZrRES6/xTL6pYezC6UiE5DIV9aTEm2ZoDV2eQ55aXbvcEDSuMOSZ+12
	 TvrZtaeiqulEnQr+Vq+VM6ktoCtqqyBe6OU8HcFm76P9razdC9llh1naLQbhuyPQD+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmKVkQoo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5679606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 05:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmKVkQoo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 343371F000D9;
	Thu, 24 Dec 2026 05:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798089150;
	bh=gV8Kx2h/N2mSZ0zZy2olg5xHZ1qI0Lj+bT9YQQChmRw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NmKVkQooYGFKf1G0jdDIJ540gd410nVYzY7AZSIqKQJmPxkq/mN8Y1YVarfNuBbMG
	 TW8k2FANeAitKw538lfpzErbX8v/LSm2++DUu7tBhNhulilk8ujok3SCH1vKKyX2al
	 mlTgYJOlN3cS1G+BL44vVuKn4J/VImiLaQK7y1PlQdvGr6LJ71Zp60cDWz6pEviO2S
	 JO4Cy2dbJATwmA1NLp1utAvYG54HNBlo3PxE5Iz8z0MQiagrB8rLWhq6DYOpmjfsQH
	 CcaVhNmjoJ3dwT0N7UymPnTd6o23dKm6jTytQ9ry/ggsVOeTU+08oL/NMvSnxi6ltT
	 DEjehg3YgeFqg==
Subject:
 Re: [PATCH mptcp-net 01/13] mptcp: don't release the listener's context twice
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, quanyeyang@proton.me, cuitao@kylinos.cn,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 05:12:29 +0000
Message-ID: <179808914970.3131.9184614474902846436@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-1-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-1-1869f51c504b@kernel.org>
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

- [Medium] In subflow_syn_recv_sock() (net/mptcp/subflow.c:941-943), the
  new uncloned-ULP branch calls subflow_ulp_fallback(child, listener).

--

mptcp: don't release the listener's context twice

If a listener is closed while a connection is being accepted, its ULP may
not be cloned, and the child keeps pointing at the listener's subflow
context. A later fallback then drops that context a second time. The patch
detects ctx == listener in subflow_syn_recv_sock() and turns the child back
into plain TCP with subflow_ulp_fallback(). It also makes
mptcp_subflow_ops_undo_override() restore sk_prot only when it was
actually overridden.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 0352a7ea8960f..1f95dc268d11b 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -937,6 +937,12 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
>  	if (child && *own_req) {
>  		struct mptcp_subflow_context *ctx = mptcp_subflow_ctx(child);
>  
> +		/* ULP not cloned: the listener has just been closed */
> +		if (unlikely(ctx == listener)) {
> +			subflow_ulp_fallback(child, listener);
> +			ctx = NULL;
> +		}

[Severity: Medium]
Can this give the child the wrong af_ops? subflow_ulp_fallback(child,
listener) ends up in mptcp_subflow_tcp_fallback():

net/mptcp/protocol.h:mptcp_subflow_tcp_fallback() {
    ...
	WRITE_ONCE(inet_csk(sk)->icsk_af_ops, ctx->icsk_af_ops);
    ...
}

So the child's ops are read from listener->icsk_af_ops. Every child
cloned without the ULP shares that field.

In the uncloned case, every such child has icsk_ulp_data pointing at the
same listener ctx, and is_mptcp stays at 1:

- inet_clone_ulp() returns early when icsk_ulp_ops is NULL.
- tcp_cleanup_ulp() does not clear icsk_ulp_data.
- subflow_ulp_release() does not clear is_mptcp.

For a v4-mapped third ACK on a dual-stack (non-V6ONLY) listener, the inner
syn_recv_sock call does:

tcp_v6_syn_recv_sock()
  tcp_v4_syn_recv_sock(..., tcp_v6_mapped_child_init)
    tcp_v6_mapped_child_init()
      inet_csk(newsk)->icsk_af_ops = &ipv6_mapped;
      mptcpv6_handle_mapped(newsk, true)
        subflow->icsk_af_ops = icsk->icsk_af_ops;

Here subflow is the aliased listener ctx, so listener->icsk_af_ops now
holds &ipv6_mapped. This happens before the new ctx == listener check
runs.

Suppose a native IPv6 third ACK for the same closing listener is handled
on another CPU and reaches the new check after that write. Wouldn't
subflow_ulp_fallback() then install &ipv6_mapped on an AF_INET6 child
whose inet_saddr and inet_daddr are only LOOPBACK4_IPV6?

That child is then forgotten, because the listener is no longer in
TCP_LISTEN:

inet_csk_reqsk_queue_add()
  inet_child_forget()
    tcp_disconnect()
      tcp_send_active_reset()
        tcp_transmit_skb()

With net_header_len == sizeof(struct iphdr), tcp_transmit_skb() picks
tcp_v4_send_check() and ip_queue_xmit(). The RST would then be built and
routed as IPv4 to 127.0.0.6, and an IPv4 rtable would be cached on the
IPv6 socket. The peer would not get a valid reset.

The reverse also looks fragile. The v4-mapped child only ends up with
&ipv6_mapped because it overwrote the shared ctx itself. Without that
write, restoring from the listener ctx would give it &ipv6_specific.

Would it be safer to derive the original ops from the child itself? For
example, use &ipv6_mapped when icsk_af_ops == &subflow_v6m_specific, and
the family default otherwise, rather than reading them from the listener
ctx.

Later patches in this series leave subflow_syn_recv_sock() and
mptcpv6_handle_mapped() unchanged. "tcp: ulp: fix torn ops when cloning a
listener" only re-reads icsk_ulp_ops, so this would still be present at
the end of the series.

> +
>  		tcp_rsk(req)->drop_req = false;
>  
>  		if (!subflow_child_get_net(child)) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b%40kernel.org
