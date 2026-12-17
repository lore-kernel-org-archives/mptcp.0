Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536715;
	b=ehsVGZYQ0pZoQXmUgyUCtr0Q4wY5PdNm8xEnWl9+nUfRFJfSjA4UF1Dq61C+zDTkRkOz
	 xTAmPnA+SGr2V1vtHpycmYIYemJo15+n6d98JWSmU2xn+wMyXPRlOyB/vJc/aScaxf67U
	 PYxPDcmyQOZLsapkCWUju1racDtrTlV3hobvWoUTmnOW5rjsOWR79ragmPyxxMV6jJsTa
	 scO8jjWMzsBYUn9tPV/JEaMXVs6DVu0rvSa4fy56XNLxH2vLNnb44o/ZBWz60gxrRz97m
	 4L31SqTmbyW7MxhcwI4ILnmy8MY9W5PaZXXmD0wvpruWtP/5A+TVY6Cq/P4FdzQPeWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CPFBYS+GcpfvtmSu0tQbJtSRUzVtyuFsiYZanA5LLeQ=;
	b=EQRyLc7BKTVHTl7RFenIEe6sTSzlaJW9e5YVbf2kQ2em1jqLrc/ElKsYOMjaUz8zZD0v
	 VTCQdjexMmXgknOyLCywblX4lSuEnQXKRkJNxYhnzW6/VfN/w5paq9/kHTzgvk37wyIdG
	 Q28op+25U/FGJ1VRp0hYl+eKCQb128pXEBIT+u4DMedpfQAy6lpKmY34jHPvpzxUUJkXj
	 xr83gJLW1ClrsHnC2VFi5+eo4nYU+KH17Njwj866rQ4l/U8Ozfisuhp7fQq6fYtj6UW7j
	 zCgDca5KP7gEk/awpTNryoO0RchR2Kn2BkzVFJMMdrFLwJ892BE6Qj2u+CO4GdYT96g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0XvDbVU;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CCD606A31D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 19:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6CCD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0XvDbVU
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-680a8ef2164so1300409d50.2
        for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 11:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536713; x=1798141513; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPFBYS+GcpfvtmSu0tQbJtSRUzVtyuFsiYZanA5LLeQ=;
        b=S0XvDbVU5amQSYrRVhjAYqKTZKGFlcCWxYdtXjSeDlmlXd1lf1+0c4t0b3VT+vXVnZ
         zUw5ryKBXW0TxBAmS+LPy2wM6d6EICIGFvN/mBYP5cNgS7pjYnMYQ+E5BfaWDEJvZL8q
         8HPmVRvzg9jaSi6my4n1F0ccd4yhm45KgzEV+ZD4InDKGxpJKCQOPFB24gV+UxNrcFmx
         myfenw5Rix9Ir6QwQaEsFKxdVwUKhcnYLRjs6qM8TvD1xYbnWwfG8PDdHIkDQIDMrnh/
         9heatzUenaXDQmS1zLmJzCX7frG11VlOsyY4SQCid7d3qpsQP+7zzpnM/7pX+rsd2oVs
         6dVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536713; x=1798141513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPFBYS+GcpfvtmSu0tQbJtSRUzVtyuFsiYZanA5LLeQ=;
        b=AAdTZ2vDVm+MnmT4oieji6TDcZxnBb1Ym8DK10MP2YtI6IQU4222N2v+BZE4jmzMos
         QaNIM/H+ipVKvjhhVYzfgCmH8DF0eCXQxcmNvn8LmvbIEcy8t33ao1+WTdvn6l4H7pml
         rhD2zbV/e/DseGh0182kOawNhdqjzjEDWFMi6twLxMIQjZHTB7C/jJ8Ih3Z8KyQ0R2kR
         nvLSZWXbGJK7S5mBO5HAOApAjCezzYjWDK2Lqh3d8RFygcIpwkgjW9AvCx8ktvoKIZch
         gMS++eBTrko2kZ4B8UrSQQLEmncsbpUjSm+VesRePxh98ZHQcDOtFEgl+fkfVSyTo04X
         izKQ==
X-Forwarded-Encrypted: i=1; AL+hErFzMB41hK5A9ZNrGVvZMd3/uvEPveDrn1uGqEkMI7hnr/ItApXiNUK3UpdlI2NLaADtSYjrZA==@lists.linux.dev
X-Gm-Message-State: AB4q+uECkCnqLsJJhskGptfnRqR05/x2Z758xXAkssnHjyFb3S+6Kpql
	CFRJ5Wj4hA+MADO5dDAe9AvYXXW+dvDh4jSV3IfRznfmhg+qd8Vk6qpl
X-Gm-Gg: AZFdTZftQB55x3LySPw9Z2q7W0HVuH+W0Smq9Rx1SgIMilM9ew3YwCoRpkfNBc8U/MO
	pA9Y8B/ma4L+j16PHUfa4hGj7OrkO2ykM/+V68TBAKhLxZLQw+OxkYYA9B/iun5o+4Fqp69xFsF
	kQjjmw1Z/viGDFbK02JmOq+dOtbTG5y5yEHcx7OeB9oIvMzetl6eZuNgBgU+9qWslIEm/WBZPul
	/x9sk3N9N0+w6KS8CcmFyrPkwI4BviyrDJJoYREe7R0bbDZuL1TxNR67xHaws9t2TtjK5B5CpFx
	8YArMb1vGv7caWQlGBuSY/EtlX2/xr9V2SEtbL67ZW+il9VnAeh9npjXEaFZCbe9X6NbVwC98JR
	CFtJw3mBPnYjmxcqDApxdozYhzYTgLmVOaG4iZa07XYzOJK4qxLuspxKm1cMPjXM4hxPfDsb99y
	u/q9Hy6TZ7bgBYSDcv8NTMxDdrv+qjwc7XE7N47Rso1msUI/lYaPYbtGpuWy/SCcMtqrKAUg3+Q
	dWOu2dcMuY9E34JplT4vc0DuslFMkf/k973hfZKVQIK6uohmYnYRGY1q3MDebV19LTVkmdN2iNf
	hwyNf4qy+5arCMmV2X5LidOZE8Pz0dfX6Cm/Jjo9feBF6gUIAkG7tHYy3QIqg5DDYO2kfNdb2uf
	WrLOA
X-Received: by 2002:a05:690e:488d:10b0:67c:cab:bd76 with SMTP id 956f58d0204a3-680bd5abe0emr1099064d50.72.1797536713420;
        Thu, 17 Dec 2026 11:45:13 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:f365:831f:ac17:62b6:1ba4:2d47])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095361c8bsm3617913d50.5.2026.12.17.11.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:13 -0800 (PST)
From: Matthew McKeever <matthewmckeever767@gmail.com>
To: matttbe@kernel.org,
	martineau@kernel.org,
	geliang@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	dcaratti@redhat.com,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Subject: [PATCH mptcp-net] mptcp: diag: do not dump a released subflow context
Date: Thu, 17 Dec 2026 14:45:00 -0500
Message-ID: <20261217194500.1004935-1-matthewmckeever767@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

inet_diag holds a reference on the subflow socket and fills its reply
outside the hash lock. tcp_diag_get_aux() samples icsk_ulp_ops, then
calls subflow_get_info(), which looks the subflow context up through
icsk_ulp_data under RCU.

The subflow can be closed in between. tcp_cleanup_ulp() then calls
subflow_ulp_release(), which releases the context with kfree_rcu() but
leaves icsk_ulp_data pointing to it. If a grace period elapses before
subflow_get_info() takes the RCU read lock, it reads the freed context
and copies its content to the diag reply:

  BUG: KASAN: slab-use-after-free in subflow_get_info+0x5ff/0x860
  Read of size 1 at addr ffff888003cc9864 by task poc_mptcp_diag/84
  Call Trace:
   subflow_get_info+0x5ff/0x860
   tcp_diag_get_aux+0x194/0x6e0
   inet_sk_diag_fill+0xa65/0x16c0
   sk_diag_fill+0xb8/0xf70
   tcp_diag_dump+0x120e/0x19b0
   __inet_diag_dump+0x15b/0x290
   netlink_dump+0x491/0x11a0
  Freed by task 0:
   rcu_free_sheaf+0x1a/0xf0
   rcu_core+0x549/0x17d0
  Last potentially related work creation:
   kvfree_call_rcu+0x1dc/0x390
   subflow_ulp_release+0x2a8/0x330
   tcp_cleanup_ulp+0x6f/0x130
   tcp_v4_destroy_sock+0x10b/0x440
   inet_csk_destroy_sock+0x15c/0x320
   __tcp_close+0x9d2/0xdc0
   __mptcp_close_ssk+0x372/0x1540

icsk_ulp_data cannot simply be cleared when the context is released:
the context of a listener is also used by the receive path under RCU,
without the socket lock and without a NULL check.

tcp_cleanup_ulp() resets icsk_ulp_ops right after having called
->release(), with the subflow socket lock held, and the other paths
releasing the context either clear icsk_ulp_data or run after
icsk_ulp_ops has been reset. subflow_get_info() already takes this
lock, so check icsk_ulp_ops there: once the lock is held, a NULL
icsk_ulp_ops means the context has been released and must not be
dumped.

Fixes: 5147dfb50832 ("mptcp: allow dumping subflow context to userspace")
Cc: stable@vger.kernel.org
Suggested-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthew McKeever <matthewmckeever767@gmail.com>
---
Notes:
 - Based on v7.4-rc7 (db76e4b3b62c).
 - A previous version, sent privately, cleared icsk_ulp_data in the
   release paths; it crashed in subflow_data_ready() when a listener
   was closed. This version only touches the diag code.
 - Tested with KASAN on rc7. To make the window observable, an
   msleep(50) was added in tcp_diag_get_aux() between reading
   icsk_ulp_ops and calling tcp_diag_put_ulp(), for the test only:
     rc7 + msleep, 20s:        649 KASAN reports
     rc7 + msleep + patch:     0 reports
     rc7 + patch, no msleep:   0 reports, subflow info still dumped
     rc7 + patch, listeners closed right after accept() while the
     client adds subflows, with parallel diag dumps, 120s: no crash
     (1.3M connections, 830k MP_JOIN SYN received)
 - mptcp-upstream-virtme-docker, auto-normal, rc7 + patch: the MPTCP
   selftests and KUnit tests pass.

 net/mptcp/diag.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/diag.c b/net/mptcp/diag.c
index 70cf9ebce833..8edcaac0a680 100644
--- a/net/mptcp/diag.c
+++ b/net/mptcp/diag.c
@@ -30,7 +30,10 @@ static int subflow_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin
 	slow = lock_sock_fast(sk);
 	rcu_read_lock();
 	sf = rcu_dereference(inet_csk(sk)->icsk_ulp_data);
-	if (!sf) {
+	/* icsk_ulp_data is not always cleared when the context is released,
+	 * but icsk_ulp_ops is, with the subflow lock held.
+	 */
+	if (!sf || !inet_csk(sk)->icsk_ulp_ops) {
 		err = 0;
 		goto nla_failure;
 	}
-- 
2.43.0

