Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887009;
	b=LYPuGodQeaQhaDNVaWtQaFtjxs+Uzvwxub0eYu+EarDPeHJPfTR21KsRfEPFI224x8Wx
	 aPMSM1iJD/r+kavW4jd1ogoXiYbHII/0XeQQZFcj+stBVl9A/48g9fa7x6YmXVIcdGLEi
	 1Tgn+w2oXbfqQF9NIlgcTy+lkMA365c11bHzINAJErrZgkfr885Z56S1zpjy+pApsMPG+
	 Dzhl+MnBFidxvZ1GQpVgg3H36/zs+rx4OeGBwrEN1xnoc45Gv/iqKApDx4/rHXX6QmEXs
	 Ue/1qzOOkJAQn1Xl+ibbCaIspPwnj6nQNT23PWv1KgNwxlzarwLfL+pTHa6NIcXhJ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nB9rCgE7zOOhmEAqOY/iStjwp42ofXWy+WG/IW/gSe8=;
	b=zyXs8nqvJ4aTlYtqh822mSf6T0BereB4ALGMhdCa8/n9QeuYZ1HMNUbhoGAstuy3MlTD
	 8Dd4ttGJomUYVGshZZWggmhlDAe6PDxep/igTS0QdPS5WDQiQa7hKWTy9mNiIJ2hPux/X
	 D1i2y0gepSntWPyFyG0ssBBpsxdEkP0RVPqUZlSdT8NMZbYv03NGzA6WbXhUSa+DpCJsg
	 SzdwNuOhpjBOXuhBBC/e1PyEC76q1zXAOBssb7zNFpDB+5QSBZRd21WetEAbitQJA8Q2a
	 S7Jxu/1MAquLHw1XXlLmYyUzc4+055XqdP1O2pq+Z9GaWHME5gpFpze+wQ0Y+CIQR8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgdHqEvZ;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C935E606A330
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 21:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C935E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgdHqEvZ
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8f37c79b2so1570857b3.1
        for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 13:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797887008; x=1798491808; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nB9rCgE7zOOhmEAqOY/iStjwp42ofXWy+WG/IW/gSe8=;
        b=xgdHqEvZOJQMi61kceVEzzuuS9oLn17j2/69HFTBY+th4Up3OdzqTkfi+QGXTyak4G
         alI4otntyVwQ1T+D2q7k5hV/v5G2oz69GR1o4LleKgn4x84DfxLfrfz6Da3IQTRecH9F
         XRcqlmr6SMY93I101SC0yl0zogUKl6XyINLla8B/mExPg0xZ8IfmZswXEFg7r4LL0B9x
         h6oWbKlxGrZtPpOJTu1K7cpgRYHpqCzd2cOcNg2mXeTocAgXUQmgIFnErhlIFQyNfYng
         TjO2liX63Cnwi7ad5TwKsz+lJulcG2OqwESt0KQe/pGOyFPNO/GNUd6sp0Io3aWN/jyJ
         qHiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887008; x=1798491808;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nB9rCgE7zOOhmEAqOY/iStjwp42ofXWy+WG/IW/gSe8=;
        b=YRJbHQoLk+z+l1m2r/ihPCXcf+Fz975WYLY7rKWxVNm7vN79YAxxYkjgs6BtDlKzcu
         QpbuszLnrDIo6pHY26gveIgv/KaSd+MOW/4cmS/JBul+iBjY4LkaOZm+l0J2/6WtRQSw
         wIPCVE4tVXtTXdq7AP06LbtFxZDgw6Hz/tWnMLeqOv8kT1hzJTgEAFJGQ5RrHB0C5DJ0
         juhyI2a9OpzRAgGa/QTRwpY6oxXwRbADoZCRRJyZ0sF77MHdBAg93051w7Pnbs4qZLgS
         aNUL5VfHZ7EYmcBuWBXSXhgIIxNrV3ca9XWg0N8MZtTUtheaO/zgvl1N9hz8uRukYIKt
         MBIw==
X-Forwarded-Encrypted: i=1; AL+hErE2Utn6btB83XNla1D2keck3kSjpt8psw/IyZ8LTVL45r4IOT/SInRB1ZcZ8hSYcxm9ZzOsgg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG85zvZ4sY6ML/g8iogOSfLPvRIeWpc9BvPZtI1LluUNQqBTH75
	eRrxLZL51KjxxqgRA5qYxkxub+NccUj6zKc0MA8FrX8+s5KSAooe2W++
X-Gm-Gg: AZFdTZfl2hzsyJFXBzmCArUBXj/9VRswzbcfb4lxkrlDDG0Ly0m3pcaoWzHuKVCLFWD
	quKB/5jwdn1ZJvl2z634zmbqcd9P150j2lvf6u1w4+7bhSi5E4rLVAHZWNQ2+pEfhLOpg5V/GLi
	FdiumRgg/gwHBZhrQv+LcGoBS10nw4Lhu+NN98ZWrIr9nQ7tGK9hSykpZ6tm7m5KXTKusvvdAaS
	n5pS+U/oXC5kEamRXrG/F9DTBFfTppJ3sXMsyUL6kTqXLhB28V8CiIET4xsI4kpLT3miLoB0ge5
	Ah/i9AV2ANEGU4ayAPzZzUrHRhbZn4+5ktZMbzexxGyIaLEYxSy6nQub2Fxr7e609WNTy53cpam
	HlER/mpmHCXFbybUqtLTV2bn3cAtqsbd3ucLzpx7Ox9uRN0PAD5BbxkzfMb6CpphykpGs/kxYsD
	oyWII1SRo2jt/SgskAmUX+ej47ZhEYf+b49vfjayX+HQ8xt+YwVJYCg2rJGyKWafH8wlN9x9PUi
	xkhq9qE37bfJNgJ0Qcf91JZd7sTKKcX910z4orEagqTxA5EVopfgA7rhWDQLeRBItoRzY2qonf8
	W0ro5uhGOwpkTWPKnMi1Nm1P/+lQVVVsv6a1C+9hmMoTiNflpVliYKNxTew1wY4LhEClauD5Zqt
	7Wwahxg==
X-Received: by 2002:a05:690c:2a87:b0:8b4:ca1a:3f4b with SMTP id 00721157ae682-8b9114bc146mr4752507b3.2.1797887007724;
        Mon, 21 Dec 2026 13:03:27 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:f365:831f:888b:1744:3725:f3a7])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b903e13000sm16240657b3.43.2026.12.21.13.03.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:03:27 -0800 (PST)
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
Subject: [PATCH mptcp-net v2] mptcp: diag: do not dump a released subflow context
Date: Mon, 21 Dec 2026 16:03:17 -0500
Message-ID: <20261221210317.1610900-1-matthewmckeever767@gmail.com>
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
lock, so check icsk_ulp_ops there: once the lock is held, the context
can only be dumped if the MPTCP ULP is still the one attached.

Fixes: 5147dfb50832 ("mptcp: allow dumping subflow context to userspace")
Cc: stable@vger.kernel.org
Suggested-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthew McKeever <matthewmckeever767@gmail.com>
---
v2:
 - Also check that the attached ULP is still the MPTCP one, by comparing
   get_info, instead of only testing icsk_ulp_ops for NULL (Sashiko).
 - v1: https://lore.kernel.org/mptcp/20261217194500.1004935-1-matthewmckeever767@gmail.com/

Notes:
 - Based on v7.4-rc7.
 - Tested with KASAN, with an msleep(50) in tcp_diag_get_aux() to widen
   the window: 649 reports in 20s without the patch, none with it.
   Without the msleep, subflow info is still dumped as before.
 - Also ran a test closing listeners right after accept() while the
   client adds subflows: no crash in 120s.
 - MPTCP selftests and KUnit tests pass (mptcp-upstream-virtme-docker).

 net/mptcp/diag.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/diag.c b/net/mptcp/diag.c
index 70cf9ebce833..59b123215b4b 100644
--- a/net/mptcp/diag.c
+++ b/net/mptcp/diag.c
@@ -14,6 +14,7 @@
 
 static int subflow_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin)
 {
+	const struct tcp_ulp_ops *ulp_ops;
 	struct mptcp_subflow_context *sf;
 	struct nlattr *start;
 	u32 flags = 0;
@@ -30,7 +31,12 @@ static int subflow_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin
 	slow = lock_sock_fast(sk);
 	rcu_read_lock();
 	sf = rcu_dereference(inet_csk(sk)->icsk_ulp_data);
-	if (!sf) {
+	/* The caller read icsk_ulp_ops without the subflow lock: the ULP can
+	 * have been released or replaced since then. icsk_ulp_data is not
+	 * always cleared on release, but icsk_ulp_ops is, with the lock held.
+	 */
+	ulp_ops = inet_csk(sk)->icsk_ulp_ops;
+	if (!sf || !ulp_ops || ulp_ops->get_info != subflow_get_info) {
 		err = 0;
 		goto nla_failure;
 	}
-- 
2.43.0

