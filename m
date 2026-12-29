Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584708;
	b=BIMxEcTk1BHzyzwqoCvihaAKNaN6JGFzNlEpXH8rq6A+0ii4686MM7XmaGH2BGpBZbSz
	 qIwOvJ40lvsyfLMBotKMxzB/OVViqeJz8RLf4vxxagHuNZggQXWHZblZ3K+OABoGXGJF7
	 2o+AJ2InZ2FXupGUveHoFs24XFbUcwXVDHBGRzOPvTcy/E8BVtUGqej+SrpaMoF2uZngk
	 i+xcMVqd6L1nExV1o3d7sEhKbjgPf1xLbv0OC8MZaa/G/myFsNzzu/Hya31ITZnei+rwA
	 ora9QuV99SYLJPKO/SZWL2jKh8gdodKcJLsxJvFnmMdviRpETCaPUQ5Ikwg4O34yUMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584708;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/9I2zZZXAxq5FIddKJkrmOVnv498DVCTyRYzGd5GR28=;
	b=NvpLzGhm1C20A+kcIKK8VbV+J+8/xjsoLR1umPxDOJjjnHvEpBIje6zIN/1IL2Wbj0ZZ
	 BMr2utzYAN5XKUxfW4qhfBmGzgWpwsTDFA36FY4vGqN5XtCNb3yjF/ChHEOXVFfNRPhmn
	 WCkqanazKo3Zy98/tHwXWkZdeaqde/qqj10KyBZJ1J0v3f5GavSLNoH0ci01s4oyH5wwZ
	 czsSHvgcF1ucHCuP10ausQDEV17ygNCcQQ1nC3Uofr40ZD+HR+3DP2ausEGNnr4f20Y3y
	 ae3+Z3Pp9VXYQGOXweoM5xi6wpm1h8nFEnr+5i+XDslroUl+m5usCRIjpmM8IAZ+RSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBxX0QY7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F449606A682;
	Tue, 29 Dec 2026 22:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBxX0QY7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 884601F000DC;
	Tue, 29 Dec 2026 22:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584707;
	bh=/9I2zZZXAxq5FIddKJkrmOVnv498DVCTyRYzGd5GR28=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BBxX0QY7CfPkOAYt2TPDEv71Gqt6YLHLnhe3SfYeUL6Nza9/srDWorQmI3mVRyLV2
	 6pAt+AIqwcEdV8uq0Mb1TFDchnHgAjmM6ndSovbr9m0mmXTibI79xgFt9QLfSkzKAS
	 8Ot6Fsopgqns+wcI775qyqmdRmh5Ku98Q4KLJZ1/Mi5QXPWSYEO9VJKF6l4IlZc3gw
	 w1LJMB4hp9TG7ZBxmvkrLpaY6Jl0vngzHn6/ZLsFxl3nPTuyl0QOFKGx0fu/e1MuBz
	 gMMEThMBLvd1SkoZ1WktdrpzVMoO6Cih9vAhibQHLuj3CKUUFxItalRDAoa8kXMTVr
	 E11Q81FLThFmg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 23:51:07 +0100
Subject: [PATCH net 4/4] tcp: fix torn CC ops when cloning a listener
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
Message-Id: <20261229-net-tcp-ulp-listener-v1-4-ef9578898453@kernel.org>
References: <20261229-net-tcp-ulp-listener-v1-0-ef9578898453@kernel.org>
In-Reply-To: <20261229-net-tcp-ulp-listener-v1-0-ef9578898453@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org, 
 Yonghong Song <yhs@fb.com>, Andrii Nakryiko <andriin@fb.com>, 
 Martin KaFai Lau <kafai@fb.com>, Alexei Starovoitov <ast@kernel.org>, 
 bpf@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2877; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=9tksmqWNrsWEzes3+1fRSkNjWEgJMJxq4HqGyrcuc9s=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNLAtez6+Kv/zvSeSeuAbtU2fD6rjjau82n9nkKjPL2
 eRAWs3cjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIloH2f475HJdMlxk73lAq09
 N5d/NjGbtkHyyGHl+eGL2h4v5cw4W8vwP6gwtvPQ7sbPui8SdqsqlTAmNd8NjjwhHcyv0641U/g
 7PwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

A listener is cloned without its lock when accepting a connection. Its
congestion control can then be changed during the copy: the new socket
can get one half of the pointer to the previous ops, and the other half
from the new one. The kernel then crashes when using it.

The ops from the kernel image and its modules usually have the same
upper half: this should only happen when switching from or to a BPF one,
allocated dynamically.

To fix this, read this pointer from the listener again, in one go.

This issue has been found by an AI code review agent (Clashiko), while
reviewing a similar fix for the ULP ops, and confirmed with a debug
patch registering a congestion control allocated dynamically, as with
BPF. A listener was switching between it and Reno in a loop, while
clients were connecting to it:

  BUG: unable to handle page fault for address: ffffffff02992af0
  Oops: Oops: 0000 [#1] SMP NOPTI
  RIP: 0010:tcp_ca_openreq_child (include/linux/bpf.h:2497 net/ipv4/tcp_minisocks.c:524)
  Call Trace:
   <IRQ>
   tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1781)
   tcp_check_req (net/ipv4/tcp_minisocks.c:942)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2228)
   ip_protocol_deliver_rcu (net/ipv4/ip_input.c:207 (discriminator 2))
   (...)

Note for the backports: before commit 55250b83b02a ("inet: reduce
inet_csk_clone_lock() indent level"), in v6.15, this code was in a
nested block: the new lines have to be added just after the call to
inet_sk_set_state(), with one more tab.

Fixes: 0baf26b0fcd7 ("bpf: tcp: Support tcp_congestion_ops in bpf")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Cc: Yonghong Song <yhs@fb.com>
Cc: Andrii Nakryiko <andriin@fb.com>
Cc: Martin KaFai Lau <kafai@fb.com>
Cc: Alexei Starovoitov <ast@kernel.org>
Cc: bpf@vger.kernel.org

Note: a BPF program attached to the inet_csk_clone LSM hook can set the
CC of the new socket before tcp_ca_openreq_child(): a reference which
has not been taken yet is then released. This is not new, and not linked
to a listener modified during the copy.
---
 net/ipv4/inet_connection_sock.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index d4185f561d3b..07bc242c8833 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1267,6 +1267,9 @@ struct sock *inet_csk_clone_lock(const struct sock *sk,
 	newicsk->unhashed_state = 0;
 	inet_sk_set_state(newsk, TCP_SYN_RECV);
 
+	/* the CC of the listener might have been changed during the copy */
+	newicsk->icsk_ca_ops = READ_ONCE(inet_csk(sk)->icsk_ca_ops);
+
 	/* a closing listener might have cleared its ops during the copy */
 	if (newicsk->icsk_ulp_ops)
 		newicsk->icsk_ulp_ops = READ_ONCE(inet_csk(sk)->icsk_ulp_ops);

-- 
2.55.0

