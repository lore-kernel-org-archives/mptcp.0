Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044068;
	b=pf6ZeEVhOUzwZhQGsr20ohjFXsKIAEcArcUW5Z+HCP8/tXYWos3eqTtVK6hhWvD8Okvm
	 IxQAOILL92DoP15Gi3kJVUnrKyje3DIyZVplsQmM9diuCv7u0/UyD9GyWolpI9AhpbtEE
	 AmPPHvSbsPgdJ9Ma5v5V3mX2yb3Wl4Oj23vksdQLETPcBilKaeE74191N0LHpa4mPDBef
	 bbU5xbTdGuZvu2m9loXmzfHZ6eU4zIPIcjBYKdkFs/9z7i3FVO3QU5+tZpmu8HIJtiIt8
	 jm9Y8smIKmUexGVhlV/yFVSouhVMkEn850yV6nAwCrbT8qo63xQ+O4w4JehitlY+OTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044068;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=R8Z450XIZfsf+JdiPvNeWcZsHUlCFSYINQwklanQS1Q=;
	b=bwYB/EwDHfjMR5BojcW3JbLP387hK1a4c7amqzO3XWSHUQYAZxaX5b8byQOyaAq2pdaN
	 fpVNFL0eHlBzaItmlNvTtBoB6cMFQGf0+bBFoGY2249nBFMlLukA4S0B4Raqq1OiweYkW
	 VXhQgL91urVcn5Dy4TBmJfRIcjzqGt8vJ1ZM70clyHSf2W4/RAZYDzmt6fwAPpnqatKMU
	 +g96RtFd3FzayoW/cVyyQfEhC/eYR44MB1WLYV7zjKkzjeMMuG60HggUX2BpqCoMOUlQr
	 5yedQ1DxmSJ+HuJQQF0rJ0Z9Lip2u/aoH00sOBG2mmVScFNRIzeg6cEHQLFCuVy+dgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOPndxeX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81129606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOPndxeX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5DF31F000DB;
	Wed, 23 Dec 2026 16:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044068;
	bh=R8Z450XIZfsf+JdiPvNeWcZsHUlCFSYINQwklanQS1Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eOPndxeXavjGH+CHEFVQbVVq2sWkL4D78ADWIbIhpIvnHPvdwWHc4YWMD+nYWB2Z4
	 XqkuKWM/lHy6RsWGXUNsjF1RDcncg3YcXk4OeGfpGP7OTEjgS8+pMucB+FBeO9Fq/R
	 D4wFJbNNzXvnit8fbhhVRNsuZiifyp4Ve23ThOZ2BgwQj4DjX+juOQfQno9V1lwylQ
	 UYZMKprtRBDC5AhYqlojVW8wqa7Qif1GU+MH7YF0ZUzp0c52VN5u+VC7bYPNpa0PD/
	 Fwh6wTxBwh5V5EJHxyER2oqFx16CAhasmFWxvmJXJfM6FfmMCf8OTbHwDHa9Hw7SUj
	 zUXpypCwhgMyA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:24 +0100
Subject: [PATCH mptcp-net v2 01/16] mptcp: don't release the listener's
 context twice
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-1-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3581; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=mPWb7r/rsz6Osb0bk07vkbprYZz7mwTl4j8wNvMP5zg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f06vnPbkeaFdyUX91E8si66Fzw6XmWCx9UAEw/m8S
 X+/fd/d21HKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCRp2cZ/hn7BZtYM4u/9fRJ
 4wmqXCwQv+RjaeWVnNaXk0rTD81Lc2FkWM4j1dPwQVIv4CX3kfdmoTc7Lv18YTH/pOC+lUWzxH1
 +sgIA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When accepting a connection, the listener is cloned without its lock: it
can be closed at the same time. If its ULP has just been released, it is
not cloned, and the new subflow keeps a pointer to the subflow context
of the listener.

If the connection then falls back to TCP, because the third ACK has no
MPTCP options, this context was released as if it was the one of the new
subflow: it was removed from a list, and freed, a second time.

To fix this, handle this case like when the context of the new subflow
cannot be allocated: it is no longer an MPTCP subflow. The original
sk_prot might have already been restored on the listener before the
copy: don't modify it then, not to use the IPv4 one with IPv6 sockets.
Similarly, an IPv4 client must not save its ops in the context of an
IPv6 listener: they could then be used with an IPv6 client.

This issue has been found while working on the next commit, and
confirmed by closing MPTCP listeners in a loop, while MPTCP clients are
connecting to them, and a firewall is removing the MPTCP options from
the third ACKs:

  Oops: general protection fault, probably for non-canonical address 0xdead000000000108: 0000 [#1] SMP NOPTI
  RIP: 0010:mptcp_subflow_drop_ctx (include/linux/list.h:264 include/linux/list.h:275 net/mptcp/subflow.c:839)
  Call Trace:
   <IRQ>
   subflow_syn_recv_sock (net/mptcp/subflow.c:1059)
   tcp_check_req (net/ipv4/tcp_minisocks.c:942)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2228)
   ip_protocol_deliver_rcu (net/ipv4/ip_input.c:207 (discriminator 2))
   (...)

Note for the backports: sk_prot is only overridden since commit
b19bc2945b40 ("mptcp: implement delegated actions"), in v5.12: the
modification in mptcp_subflow_ops_undo_override() is not needed before.

Fixes: 4c8941de781c ("mptcp: avoid flipping mp_capable field in syn_recv_sock()")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: don't modify the context of an IPv6 listener with an IPv4
    client. (Clashiko, Sashiko)
Since v4: new, for a crash found while fixing the one of the next patch
---
 net/mptcp/subflow.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 0352a7ea8960..1729c4db5f77 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -937,6 +937,12 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
 	if (child && *own_req) {
 		struct mptcp_subflow_context *ctx = mptcp_subflow_ctx(child);
 
+		/* ULP not cloned: the listener has just been closed */
+		if (unlikely(ctx == listener)) {
+			subflow_ulp_fallback(child, listener);
+			ctx = NULL;
+		}
+
 		tcp_rsk(req)->drop_req = false;
 
 		if (!subflow_child_get_net(child)) {
@@ -1681,6 +1687,14 @@ void mptcpv6_handle_mapped(struct sock *sk, bool mapped)
 	if (likely(icsk->icsk_af_ops == target))
 		return;
 
+	/* ULP not cloned: don't modify the context of the closed listener */
+	if (unlikely(subflow->tcp_sock != sk)) {
+		target = icsk->icsk_af_ops;
+		subflow_ulp_fallback(sk, subflow);
+		WRITE_ONCE(icsk->icsk_af_ops, target);
+		return;
+	}
+
 	subflow->icsk_af_ops = icsk->icsk_af_ops;
 	WRITE_ONCE(icsk->icsk_af_ops, target);
 }
@@ -1875,8 +1889,8 @@ static void mptcp_subflow_ops_undo_override(struct sock *ssk)
 #if IS_ENABLED(CONFIG_MPTCP_IPV6)
 	if (ssk->sk_prot == &tcpv6_prot_override)
 		ssk->sk_prot = &tcpv6_prot;
-	else
 #endif
+	if (ssk->sk_prot == &tcp_prot_override)
 		ssk->sk_prot = &tcp_prot;
 }
 

-- 
2.55.0

