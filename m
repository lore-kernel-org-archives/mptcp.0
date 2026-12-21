Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.74.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882721;
	b=xRGfroo8QkcpSLOzJtfW1ZYLpYVGL5wOYrc9dPuBmMgcSSWTVHAEYwH1Br22EpJBqwtA
	 E3NYYKXHSo1IDbID6LKuU6u0RBdn4Fe2Xo0It/Klcje9r9DUzByvhOCnlYCrXXpJPDvuY
	 v3+I+lgM8L93hEsNx8OLkqJYmHCLioOxpGbNidlrLrIHvDk2wKt+zosZ5kfIkkF79BkAZ
	 9LEltmgh4Or8QL1kYldrZu7dpNiwdTGGHIjXCrpVcrKn+11xgpF8y2OfWRvNKnQXdxuLM
	 0me1KMH+KNv0EvXB4Ox08MAqVx7wjCt3ZlEbSFLV5yyj0MEkmW3bJj5MyFrby3cbWSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882721;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Date:Subject:
	 Message-Id:Cc:To:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-JNJ;
	bh=2a0b+j8Tffxqe4kO5gJ28NxCuGT0NGRvjJSoD2KAGAw=;
	b=deA+yumXpa7qwhkAIqFaApoGPjGcaNS7+SNtr3mcCoK5QFT4WCDnBhJOobbZQlRCsGkH
	 4AWSgWXnPsOnLlGRuFezct4/WmIKbAkzMSPd6Te78RN/O1phExijmCvLWSuDhtQWFuZKn
	 fdWlsrOlBqkhJM23LpiJ0CAKF77r2lhhvkHvXNFDPswvSAUob8SSYbixFKGxqyWXBtEup
	 G9Z+ToPJDlDtHaQCvTVWvqQNUk8pEB0b8OLPyMBDmoklr7gTP7rz7Dwwta1qkCtlU3Aaa
	 q7NDzsPAMXOfn6fKA34li/qe6Dvcn9zDDoqC7IhFB++tSGqNTZEwYu+isxViVXg4HDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=k9Apbak3;
	arc=none smtp.remote-ip=57.103.74.161
Received: from outbound.ms.icloud.com (ms-2004c-snip4-11.eps.apple.com [57.103.74.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44F8606A330
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 19:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44F8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=k9Apbak3
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-20-percent-0 (Postfix) with ESMTPS id AE7751800132;
	Mon, 21 Dec 2026 19:51:56 +0000 (UTC)
X-ICL-RepId: 01a29a29-21ba-7d80-b4ca-77ab43cbf103
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797882720; x=1829418720; bh=2a0b+j8Tffxqe4kO5gJ28NxCuGT0NGRvjJSoD2KAGAw=; h=Content-Type:From:Mime-Version:Date:Subject:Message-Id:To:x-icloud-hme; b=k9Apbak3Lwkd6Pf6r4CdgRqNP4NzkjrviWgbSbwrtx299ySKbO7kQS/l94YJzzbou27TTlMXNsEZJAIFgWvvtfbGVEdgrQcmNT9P5AS34j0kpR7RMr7kcvyz3XtSwzljqWOEqws+3N2rMp38sRgE8c9dffmlq+KI8AuffgfYF6E3gKQZVBTjvzhhmbtixRnqnj7ddvg3zqg2dqCwC9eIBU8k+t8E3PxojNIc2g5yLhqOVRS9I3aHPHi99dEi1K05O5UM4t6+XWbpsUhFJ3PcwHjNAiURMJz9FzEBuw3VJNIVfKeyKTc2oX4p8+OgaPwwTAT1NIaJ2MsrCxlykluhog==
Received: from smtpclient.apple (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-20-percent-0 (Postfix) with ESMTPSA id 9DED9180019A;
	Mon, 21 Dec 2026 19:51:55 +0000 (UTC)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable
From: whipsee@icloud.com
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (1.0)
Date: Mon, 21 Dec 2026 21:51:43 +0200
Subject: [PATCH net] mptcp: diag: fix use-after-free in subflow_get_info()
Message-Id: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org
To: netdev@vger.kernel.org, mptcp@lists.linux.dev, matttbe@kernel.org,
 martineau@kernel.org, geliang@kernel.org
X-Mailer: iPhone Mail (24D5036h)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0NyBTYWx0ZWRfX7PQY4j/hoDCy
 CW1im4WqILlttNX5isDkNO4bWCA+gFGpEesxroxeXotnhmTyg0NQj6hE6EEJzHb6OjhcLXjwHwG
 K1bcOVUnSvAy0YdezPk3AT1Jez0mA61epsGoIAW17D4LM+b1bnqoqsrtSE6uVnkuLbLQIajRwzK
 wumxCiwjjWmVm1biUrxL15Z9gTWWLoBK9Ji7ZzmLwofv3Bt6Cg7jRiZq4BVIsf8hxCkpxR49NMR
 PN29iYchT5pTczcRXLKB1yyGtltrDANsZ5wC6osexNxSEOhd1qD6/IB/JykOCDmRywYZGlSzJ9E
 cwTsd52wbHbymmWhD7nOuZfW0bs8nkmPHoW32is/6pT94DU5/8t7THoFch5bD4=
X-Proofpoint-ORIG-GUID: 2cK2BtvEBPmofc7QuQCmjVD9QpqKGj2w
X-Proofpoint-GUID: 2cK2BtvEBPmofc7QuQCmjVD9QpqKGj2w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0NyBTYWx0ZWRfXzbIr+2TasQs4
 XWMxbPGLEhutaS8Z3nSOoN1H3ejQq2Jk9vKBmfyR9aeUNaBZzMIzuVpM1bA+pJ3FzQWHPLiVrrc
 vC/viDPkq0stf/3GDS8QfLOHPHlS2wY=
X-Authority-Info-Out: v=2.4 cv=OYgNnRTY c=1 sm=1 tr=0 ts=6b29835e
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=CiqM-0kdyKwA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=wbbCu9YnSpm8ZdSLOl1R:22 a=AAKO-It69yxVJjVG_j8g:22 a=WLPImCM-SgL-2HRwtqUA:9
 a=CjuIK1q_8ugA:10
X-JNJ: AAAAAAAB1pbbquJlF3q183uZFvQXjf91qsKLJ3bE5y7uZ1E1Iurcg+Z4Ho0XzkYk21pgHT
 x+5fez/Hd1w3UenmLw7+CUTN4i0ekPnhhSsqEGzMEUPaE9OG4HcUgt0bneyuBPPfiTED6q
 QbEeu+WLAeJNjbOeAZ6apnRSwWod8+AYKVktcKKQHzktlf5y1np3M9LNcM8PYxnIikyKpP
 Amy9FB4GDCv7Yg2XI511UcHqDaZmwBF7IjuJmMcleKVQVWBSEVvH51h9cO5xTOlxPrx6Eg
 5xOhmrVVxMh1C66J4uogXbRpn4LClxgwP/2Vcg0byqCJyFIqfE++VLpg/0EDV5msiXp1t8
 mveFGKwCpQX9GUlTw2g2EMNFw/NdwRsFJ4kMnSZ4P030rv56FvTkIqfdNhCvMlXaoc+hYQ
 9km7do/XH0hoNxoJQisEPgPVjCNNW5LCPRM7tsTohbBK1ELZRpukOaseMlwEtf0vRyqb+L
 9u/Lk1yUJqEyCYYELGdGPhVsGR6RKpnZcvhvd0Iy4gLNy3EEGsLZnW/Y2P5CCFnNU/67DD
 uoS0oTUOD10ANIKWQlVuNL5Gwm8OgsOnkAQBE44PvqnvipKWXhLa5cr4efMLrG3CiAIj7y
 /vjlY4dylsbg1mEq/GnV0KUt8sz+Y5OUYThdk4JKHoOWIMrIbY/QPsJM7aM85hOVuQ4M3J
 7tpCEM0gthd3o8o5BiDvTn3Pop+hrVpyxYPn/sRySkYOlgtq2XsRPIKnMATu07sucYzg2L
 ifaBdR/uSW7vNC+g4vQ0pOlsBAVA8/epNXNeNBWG3D/It1lOSWV9miAb7GtrKOQlj9I4vH
 zkmqRVUV/XgS5xwlbF6OkCzC2oeaNeKkM6BW544bAX2zeV6zm8Rzre1FmWpwRILoyT/F08
 qRclBxsUUGFlo+joEsJ9lBOatauIVsT9lKa9vvTRM3ZPw9+IIZQptnNwPE3SwY3xOpAs+s
 B9qsOlmbThMvAxE/v+W2z3IuODksH3ljttVEo8FYMUxWkQr5ziAf1vx8Ohf7f5MbcVyA+a
 zfz4zn9PsbRHAtmcLhyXiCaZYGAuFTbLMfen22AmP/Wmw2DwXuAjtzcmTXOAOM2VlumI7v
 tBTTx/lx5q0t7zecQAuNqz53KiPNnD+ylUwsCT8FMtGl6esMQYWofklzCygos/Xy21jWv7
 ljhHOwaedVhkfB/00q8BO3yz0l5355psnKRfNeJq0InW7p8a3iqtqrESotbUyXoT8ClmTO
 75xXo7KknqHBeTPZGOOUZhyBnU9sK8Ekw+cH4JQOhLANoGd58zuwvnYJWBXkTGXBPxEvHJ
 IHUi+AcGuEp0WCYuba

tcp_diag_dump() collects the sockets of an ehash bucket under the bucket
lock, takes a reference on each of them, drops the lock and fills the
netlink reply afterwards. For a subflow, tcp_diag_get_aux() reads
icsk_ulp_ops and then calls subflow_get_info().

subflow_get_info() takes the subflow socket lock first and enters the
RCU read side only after that. If the subflow is closed in between,
tcp_cleanup_ulp() runs subflow_ulp_release() under the socket lock. That
queues the context for freeing, but leaves icsk_ulp_data pointing to it.
tcp_cleanup_ulp() then clears only icsk_ulp_ops.

When the reader waited for the socket lock, or was delayed before it,
the grace period can end before the reader calls rcu_read_lock(). The
read side does not protect the context in that case, because the free
was queued before it started. The reader loads the stale icsk_ulp_data
and reads freed memory, which is then returned to user space in the
netlink reply.

Check icsk_ulp_ops again once the lock is held and the RCU read side is
entered. A cleared pointer means the ULP was already released, so report
no subflow info, as is done when the context pointer is NULL.

The window is narrow. To reproduce it reliably, add mdelay(1) before
lock_sock_fast() in subflow_get_info() and dump MPTCP subflows with
sock_diag while short-lived MPTCP connections are created and closed.
KASAN then reports, on a kernel with that delay (line numbers include
the added delay):

 BUG: KASAN: slab-use-after-free in subflow_get_info (net/mptcp/diag.c:40)
 Read of size 1 at addr ffff888003aa6864 by task poc/38

 Call Trace:
  <TASK>
  subflow_get_info (net/mptcp/diag.c:40)
  tcp_diag_get_aux (net/ipv4/tcp_diag.c:103 net/ipv4/tcp_diag.c:138)
  inet_sk_diag_fill (net/ipv4/inet_diag.c:333)
  sk_diag_fill (net/ipv4/tcp_diag.c:284)
  tcp_diag_dump (net/ipv4/tcp_diag.c:538)
  __inet_diag_dump (net/ipv4/inet_diag.c:823)
  netlink_dump (net/netlink/af_netlink.c:2366)
  __netlink_dump_start (net/netlink/af_netlink.c:2481)
  inet_diag_handler_cmd (net/ipv4/inet_diag.c:983)
  netlink_rcv_skb (net/netlink/af_netlink.c:2591)
  netlink_unicast (net/netlink/af_netlink.c:1342)
  netlink_sendmsg (net/netlink/af_netlink.c:1927)
  __sys_sendto (net/socket.c:816)

 Allocated by task 46:
  subflow_create_ctx (net/mptcp/subflow.c:1938)
  subflow_ulp_init (net/mptcp/subflow.c:2077)
  tcp_set_ulp (net/ipv4/tcp_ulp.c:150)
  mptcp_subflow_create_socket (net/mptcp/subflow.c:1899)

 Freed by task 12:
  kvfree_rcu_cb (mm/slub.c:6897)
  rcu_core (kernel/rcu/tree.c:2919)
  handle_softirqs (kernel/softirq.c:669)

 Last potentially related work creation:
  call_rcu (kernel/rcu/tree.c:3395)
  mptcp_subflow_free_ctx (net/mptcp/protocol.h:819)
  tcp_cleanup_ulp (net/ipv4/tcp_ulp.c:124)
  tcp_v4_destroy_sock (net/ipv4/tcp_ipv4.c:2491)
  inet_csk_destroy_sock (net/ipv4/inet_connection_sock.c:1305)
  __tcp_close (net/ipv4/tcp.c:3319)
  __mptcp_close_ssk (net/mptcp/protocol.c:2764)

Fixes: b8adb69a7d29 ("mptcp: fix lockless access in subflow ULP diag")
Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Mihalis Haatainen <mihalis.haatainen@bountyy.fi>
---
 net/mptcp/diag.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/mptcp/diag.c b/net/mptcp/diag.c
index 70cf9ebce83..a6827245b9d 100644
--- a/net/mptcp/diag.c
+++ b/net/mptcp/diag.c
@@ -29,6 +29,13 @@ static int subflow_get_info(struct sock *sk, struct sk_bu=
ff *skb, bool net_admin
=20
 	slow =3D lock_sock_fast(sk);
 	rcu_read_lock();
+	/* tcp_cleanup_ulp() clears icsk_ulp_ops after subflow_ulp_release(=
)
+	 * queued the context for freeing, but leaves icsk_ulp_data danglin=
g.
+	 */
+	if (!inet_csk(sk)->icsk_ulp_ops) {
+		err =3D 0;
+		goto nla_failure;
+	}
 	sf =3D rcu_dereference(inet_csk(sk)->icsk_ulp_data);
 	if (!sf) {
 		err =3D 0;
--=20
2.43.0

