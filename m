Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349975;
	b=UqBbgi5s1fZi+Qr/CjV+q8crlouLV9zwILFtSwK2ZzvSMNfmN4HF31QgaV6Df3z/7HJ5
	 m2IR++XJoRIsH5QJwTZI8U7qUi7IDw5mrJrPQPgmOVJJEpSptS+/Eo2hlbU5FUtMTNvLt
	 D08cjEFYEyifQZrsxi+IO2R8ccjMsCHmwwTpp92crpS05vQpc3Pn4vqRUWe6zMcgvxOba
	 +l0YQWTxnILdyt/Kgd7wxRMS2RAQCpq0qh4WHmKQWRjp8r5x99loBEvEaQTxd4lGsHq73
	 SYK/5XaUClOzE1JO1QxeEbgr0IhDXtMB/TRkOP6aHgLpOsnA8/raSUXPUEYkwaD/HiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ECq1CAsyGnK7DxLU7NRxLtrGsgb7tRmjfPmrczAS/NU=;
	b=iSmaw8oSfQvIu6GvOZfaPilmkI3ns+pDb0bzebnFsNSgPYVqBfEecGLkMSCeZlppKOoj
	 CP2jJXXDFpc/x84v3aIBw1Ifo0tjngy6PvprQ7S5Cyp3upQo7mO+qUcxrUaMvHCi8XVr8
	 VzY7qISfdQR42vtiMRUI0MLmnonmTKYCHQVOOpGc2TEkU+lmxPcaZLYkHYZKuoXih6NY9
	 8k1KUW+XlF6m1WHrhpOBP8SK0R7b/O/L2kRtXWTSh1lgP534noN/Sjhwenuj610Z71bA+
	 U49oHV060Kl5eBvh/FS4IOacTv9QZ8EhkSBf4dy1ZnUq43rTmn4KH1T1pb8g0pN5F7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfT+FSVV;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19759606A32C
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 02:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19759606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfT+FSVV
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so476869c88.1
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 18:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796349974; x=1796954774; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ECq1CAsyGnK7DxLU7NRxLtrGsgb7tRmjfPmrczAS/NU=;
        b=vfT+FSVVSVJqhpGaFCOTTzl3Togl8ZMhUHuRbRhIXq+ey6n2TZmn85mYlLux2I7Lcn
         0Q+KFcJQ1ib+uJ2+XjYNHCxPmfSWG7NXSMCDkDPjXw2bd6i/WCMs5uFjpRDOZA6Kiowl
         3oSs7LI8LcdRYClhoFF3WNhkFD0u08X3Uc5at5A4JAa9sLspNaPtAegCFmxAvASleMSv
         lx5jKvkqhUsHsHCfMSStDsunomyoYEn9cet8XxfeJmYh+ahAHujyDQunRLoyAsuovAmc
         FEnYQxyYwHdWSumCbZMyibv5fOfYSRu51+tHNlB7UqlnSv5mEiZYg9pQX78LWbDa8ouz
         T3qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349974; x=1796954774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ECq1CAsyGnK7DxLU7NRxLtrGsgb7tRmjfPmrczAS/NU=;
        b=exdZdrP9Qu78guMiQYW57LvnFLfJ+aqBx5wLB7sqMFkeOyIkwxenSs8FmVt0wi5WFy
         pk6d0RAmk9JXVdATcRlwmiIrQv1svP/WZKsY/RpIdt1pdPBK45KS0O2WqtfSBlr7pfTw
         adUS9bw+GRLBELOM3LdAj0NwlOwsrkYbLehBgHDOK4iQNNTfvwRaYZoY/HKXdz8EXm62
         i7JQfMt11VCn5FRuepyHY/x2rTS+E4FEpsQDceAHYJjGZnK9H9FWYJ6blWEWyxxIvgVL
         ccz0etlRje13r20b6JOxL1PGvnW2QJPKqEUdP9bh1cK87hcfgOLOVB8HBSpYr9RRl+iE
         aD6g==
X-Gm-Message-State: APuU4Z/w7567DhT5UYGYDYqzDMrK+d9XHyRMVG/b08GWJPtG0AEBx9Ph
	WS2uYf06+DT7Bk71jmDMmEKbAkgIsPPT6FpoD2Bc6og+bGU5p27+ZC8dr+47WYX+C3g=
X-Gm-Gg: AZFdTZckXGNsfpuBLG9WE/D7K0RUUol9Kzp4A7G6ywGcqQOow7FpXoQVExIwVBqWTh+
	UowLnAVtRxyHeO17ti6rziaEHEZHegl5D++wvdPuBjaSfc0oOMvkbEcuVOoPF+kHV1LIiiW4HVK
	KafwDSGoPSa67t6teiq2LeFs74citRO9ndC/ApNGY5fEMIWRlgx9V27Hr5QjnIJp/MS6KhrIRXG
	CcqU/4F0WrGIgbOjf7algp6c7i12KRgBYyvQq/gVscZd81aMziPQU/csoWV/naKrBlbclX8dlKA
	m/s+pouzpaNpHPPMMK34O8gF/8yaukZBoIlp+tHAxX479u90gPhms9omqFXvKByNzyKX24Cok33
	H8uUxaotufz/+pHxwmW8v/Yw3FtaASyhhOB3XILWNCwxp40I85buwgWQTbkI0hrVvqVP2GQkJlG
	0O7YTiTnvqgxzQUaAXBCVNb6pE0B52WVMdpP6FpF+G4psL4hpmQYhjeqIHJYQQidu9B/ougasfJ
	3iGLbi8+UAReog931Kbm2bXlfpZHlU6RB4WQYACyHkaszmRpVdQi9PwaRYuyIu5jjWvvXPRcfdL
	j+k4dHGjawzyAr8gCixnDDI=
X-Received: by 2002:a05:701b:2507:b0:1b2:43ac:d3a3 with SMTP id a92af1059eb24-1b5d70f7034mr592735c88.24.1796349974129;
        Thu, 03 Dec 2026 18:06:14 -0800 (PST)
Received: from localhost ([69.63.205.27])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm2506023c88.6.2026.12.03.18.06.13
        for <mptcp@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:06:13 -0800 (PST)
From: Lin Lei <llleigoing@gmail.com>
To: MPTCP Linux <mptcp@lists.linux.dev>
Subject: [PATCH mptcp-net] mptcp: check app-limited status on subflow sends
Date: Fri,  4 Dec 2026 02:06:11 +0000
Message-ID: <20261204020611.3657002-1-llleigoing@gmail.com>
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

mptcp_sendmsg_frag() appends payload directly to TCP subflow skbs,
bypassing the tcp_rate_check_app_limited() call in tcp_sendmsg_locked().
Once the initial tp->app_limited (~0U) mark from tcp_init_sock() clears
after the first acknowledged data segment, a subflow that runs out of
data to send can produce unmarked delivery-rate samples
(rs->is_app_limited == false) on subsequent writes.

Unmarked samples from underfilled flights can overwrite the saved
TCP_INFO delivery rate (clearing tcpi_delivery_rate_app_limited), count
toward BBR's full-bandwidth test in STARTUP, or pull down BBR's
windowed max-bandwidth filter. Commit 6d0060f600ad ("mptcp: Write MPTCP
DSS headers to outgoing data packets") introduced this omission when
switching mptcp_sendmsg() from sock_sendmsg() on the subflow to
mptcp_sendmsg_frag() and do_tcp_sendpages(), below tcp_sendmsg_locked()
and tcp_sendpage_locked().

Call tcp_rate_check_app_limited(ssk) in mptcp_sendmsg_frag() once
payload bytes are scheduled and before appending payload to the subflow
skb and advancing tp->write_seq. This covers tail-skb appends, newly
allocated skbs, zero-window probes, and data reinjected onto a subflow,
while skipping early no-op or error returns.

We hit this while testing MPTCP with BBR under periodic small writes: on
a 100 Mbit/s, 4 ms RTT veth link, 25 writes of 200 bytes spaced 20 ms
apart after a 2 MiB transfer reduced the subflow's BBR bandwidth
estimate from ~96 Mbit/s to ~2.7 Mbit/s. With this check, the subflow
marks sparse sends app-limited and retains the ~96 Mbit/s estimate,
matching plain TCP.

Fixes: 6d0060f600ad ("mptcp: Write MPTCP DSS headers to outgoing data packets")
Signed-off-by: Lin Lei <llleigoing@gmail.com>
---
 net/mptcp/protocol.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 550e7aed42a8..f3950d55c3b3 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1536,6 +1536,8 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	}
 	copy = avail;
 
+	tcp_rate_check_app_limited(ssk);
+
 	if (can_coalesce) {
 		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], copy);
 	} else {

base-commit: 9442ea6c3dc61f5d85d5062eb31a5437c260eba6
-- 
2.43.0

