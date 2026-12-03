Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309511;
	b=qVuN2kHPRuYPqfZhEHosAWCJxh7r++E+b5rnYunBd4nw7zYb4M0V2fpEyD0N4BMwimEc
	 DhTlB7omKzVQraftwg23w2YT6iNFzkpomaR71t09ffXDYFPBlZrfNs0I1ozr1U0ywalcY
	 iGGlLenyyx+tnaf2dKlqFyyZ4S2s+kjl0xlcN3NCuXhKRI09uKcd4x3pYidwPlrXFi+Ic
	 +S9CE9DFL8ulhdgNZPliFCwWB8vECn65xxzq4dIcVWu3ERLT09HMEXPuzEY6Rr4Teo27Q
	 iDG7/fplrWlNNfDZfySBne2WsfY4Km9f18XNOKd4I9P8WdERIoGYhhAHD386SA6NF1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6wDr2iucpRe2Vr6MbN/r9NiAK4jenKi5F8uRMePPYu0=;
	b=RQ8TBilgqwr/jgjjmLB7C1uYyLfZUZWov2x7FQi3iBSXQMrYIep72dtQaia9+Qw8Ulh0
	 fLWBNT8DCr/EIgH36L1rUy8RarzebRTioAVvQ8hU71r3uJE64H7g0OH96ymqzp06mgxJp
	 CfpA92/8vnveY7e0x5/r1PTVcs6YopUzk8Krih7STGIKgoxwRuFpQFlsWECJQ1RJxFbRP
	 9bAWa2UyVuOSFWnQPwow/r1YS2l7+LpLcAZ2QTd3JPwj4XER/V9Rww1gMKSD/gnN0M9Bb
	 P/LKtVavvfu8V9Pk7ENRm47Zd5b60NL3+XEpswVDHhsaB9mb8Fw+Cj0G2RnwuEWGhpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlljIThE;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA75F606A33A
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA75F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlljIThE
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a9f9473029so10750078b3a.2
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 06:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309510; x=1796914310; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6wDr2iucpRe2Vr6MbN/r9NiAK4jenKi5F8uRMePPYu0=;
        b=WlljIThELAlXt9szGCDZxp5CmqJZi1KdgldW/cH1VywCbk54syUFqFgUdPET0gkY/v
         DABfmdAou+ah/yyWYMH3jFrCvCzIsSsZs6MZIipVidfxvKkNu0xvPjofqaiXH+WG+2XJ
         ym3//yoRpQTpMMPJDT5NbyszWa6+tFehDGxvr1oSltGV6HQrWrejg51TD9+nAWA/rUJO
         rmboS37Ogi431agi9jbLUTgKxCOrxaNvk4wwBcwazMVYT2dfqaUznFOeYJv/ZRXaJ05r
         Pcgwn/A1Lfbn9NWa4B0KWa5h8fljg5cKnfiGY+S82ipQ2lopVEl+CyJW032gxyd0Zq3E
         Y7fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309510; x=1796914310;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6wDr2iucpRe2Vr6MbN/r9NiAK4jenKi5F8uRMePPYu0=;
        b=zAnv6wgBMm2hiQKv4k+BkTsboQGe0eUys7JMlvnC3Y+TFneu/7ovQcHc7SCR5nj+/W
         kdf/ICcnmLVFXF2xT0bQ69SZZ7Gy+xpUflfumTQCuUQhEoYu4RqBZeakLC68VYOfvqyr
         lMY0slf6RG6sYk/4OHThsh7u9qAqfoz7ZVEhh/sF0qnGxJS12fMYKBFqFwbD3+Sx8n1E
         I42g95kjNaEqLrntbRR12vW0qYhbXtXtXInZV7tybxQRmncnN3hCYP2flD+KnP9sXh8t
         xbSzrhjJu/URNI6z3f5s07YR11r003GhEbCw+CuFC9sfEMLgMKkyR2Q5ufxM7xnSh+2W
         2vKw==
X-Gm-Message-State: APuU4Z/vmvM4gc4WRLLwqZYGtV2WWMx+djxrLSKgMcAi7+Ly5Jh6gJzL
	0hEvV4NZ/qUHvOuU8JxVEFjjGf0acJX3nFLmL7pHN5sGbPKsiOgVeCGeInzFQggvBbM=
X-Gm-Gg: AZFdTZdrxujAWzOGycCexqw4GD8tnVLVEO/vk4MW3ajk3EHrhhUUsYx1u9WHL6d68oV
	iaeK7okdNrvtl9IfHP/LL3u4tUs6QGBnThAjNnecDxY36FfI2ASP9ArvcaxfNsBC7xZnNZLJXf4
	uSfGA+R50h2LELz4NCbmvaO7z54FEJeEl5Ox5aD61XooaAVSITdTcWPZXN6gNX5xMHAWQwj3fcO
	UvG9y8qoJfLNPfFE3kiTLoB12fhmjQVrpbSA+m76jpeYUwXUh6dIogoYXQCJ6/iv/hvDJX0DUNr
	MEVAdcDdCH9Qm4MVHXPTa7Jy7X9gchr1OCZLs8HCx0zcrU3FeIVOd4LQ2TmBQQOkgePpbWE/YId
	XDUWnZnLXLGtm+6/T0slvpMC5hi9wnkxPZ7nULKnzu75nHUiq8cfwPE1CyrO+aZdKIGO3FeWJUE
	CrE00Yhat6le7kL30BH475MhmSvLWtnL5wfsoUrqn38Z5uRywGe1uqq6C6hXxPM0IQALiUNEJm5
	OSJEv7cezn+kpSy0gpOSnzJAbqTktMcJ2VRZycWoQ6bOfI5zvD1JZiJXJw+BqzgQwLH/DDp1MwX
	yE3q+Lkokyb118adxxmpg39psoTA+8pLrSCrmcYhQFZQHZmFgCXcregGKr96rVwdGLdrvAx3chC
	SiEVLo+GGD48QDWvWfp6X+qdMCvrS/C5JXo9vR8vR
X-Received: by 2002:a05:6300:68c2:10b0:408:d8f0:5420 with SMTP id adf61e73a8af0-408d8f05c1emr20322934637.42.1796309509866;
        Thu, 03 Dec 2026 06:51:49 -0800 (PST)
Received: from zibuyu-fedora ([38.255.17.51])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm24107526a12.13.2026.12.03.06.51.48
        for <mptcp@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:51:49 -0800 (PST)
From: zibuyu <zibuyu423@gmail.com>
To: mptcp@lists.linux.dev
Subject: MPTCP WAN failback measurements on v6.12.51 and v7.4-rc5
Date: Thu,  3 Dec 2026 22:51:21 +0800
Message-ID: <179630947107.20.1865277057750003534@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

In issue #581 a long-lived OpenWrt connection stalls after WAN service
returns and the remaining cellular capacity drops below the application
rate. A fresh connection can use the restored WAN. Here are measurements
from the corresponding topology on two upstream kernels.

The QEMU test used BBR, the default MPTCP scheduler, the in-kernel path
manager and a 10 Mbit/s upload. It removed the WAN endpoint, brought
the link down for 32 seconds, then restored the route and endpoint at
the original address. Eight seconds later it took two of three cellular
paths down and limited the remaining one to 2 Mbit/s.

Aggregate acknowledged throughput in Mbit/s with high-resolution timers:

    Kernel        Existing connection    Fresh connection
    v6.12.51                     9.99               10.00
    v7.4-rc5 based              10.00                9.97

The existing-connection rates cover seconds 100-180 of the upload. The
fresh connection was measured over seconds 5-15 under the same final
link settings. MPTCP_FULL_INFO showed that the original WAN subflow
(ID 1) stopped acknowledging data during the outage. The new same-IP
WAN subflow (ID 5) had already acknowledged data in the first sample
one second after restoration on both kernels.

A separate carrier-only experiment kept the original TCP subflow alive.
It took about 24 seconds after link-up for WAN ACKs to advance. The TCP
backoff was 7 and the retransmission timer was about 27 seconds at
link-up. This offers one way to distinguish the two cases in a trace.

The sustained stall from the OpenWrt report did not reproduce here.
A subflow ID, bytes_acked, RTO and backoff sampled before and after
failback on the affected router would help identify which case it hits.

Codex prepared the test harness and ran the emulated experiments.
https://github.com/multipath-tcp/mptcp_net-next/issues/581

Thanks,
zibuyu
