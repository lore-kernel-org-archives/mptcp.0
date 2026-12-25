Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176372;
	b=TGifPxZG5X6ly7qpywDlekUZmDtVEmhA1c/DGTzdoi7LbM8fbYxV50gV46h0ulmYEp15
	 azKdLeQzqP9qWbMm2CzppWy5/mWrnkYHlbEtwAt2agjXGj6s9wiwJZRuUBE9OCKJ5oFUX
	 1BwsV4ME9CMKmBERBNdc+bfCt2l5C2ikuzslcdErorLHaW11Q3kPMJ1AOQcF/xnZNzA2a
	 cZ7uHqmhkKWkR4eWtnYMLJ52JRahO+6J4o7xTGbdgEGJ8AUshjl63oyvmn/8qnAu/SHuf
	 DBpdTNcJ2ouN1o6+WB6KNd3ttQLF3tv7F2vzHXvVF8DadxM5Hoow6/py1Sw5b3hNIDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176372;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ylxoZgycKvSLi+XG11RtUFXNrVz+Ce0AVINxZ5XHAJU=;
	b=0/UJ537pebiAf5VhR2DGX82x4mEniHx2+Smuc7/mhOAzHTmspwZQMEriKiIJ3OG3F7mK
	 7EcFbhJSddz5WXaTiRHWyaxkumRIGh+WCAVVc0TxfAD9qRaxP/zdn05h/laMpPTcTmtyR
	 m+IU6398cBe5as8ZxMLP4100SneUo7EElMfS0lJYYcEfOP5yGOKLHGx0tMB7io4LivcL0
	 rXpSFvj9iW3e/7asynUcH4/ukSKh/5I0zpRBZtIrTATvYGxgXn4DYgtBc5WhNSoCQCAzx
	 KDd7ce/tsbxdkNhYe5HKRa1CzsImxDhjUsrwU1v0c6xIXPg2pxJKqG1MmD6D8V0RCJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nK+MEupS;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1C160A380F
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 05:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C1C160A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nK+MEupS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798176373; x=1829712373;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=ylxoZgycKvSLi+XG11RtUFXNrVz+Ce0AVINxZ5XHAJU=;
  b=nK+MEupS/X7KDiw4kNaHEYhQDu/U5qBjlKYxyflcOr57VVmsUmioV/Md
   R5gmePHlmj09O3RKY7rTHFCVQxUX3Ty0WMu3Q0eykWCBLpyP2EpV8lnHj
   2zMCcmh7eM8ynnCdkJyFBH7jEuGfz55ztOd1OO2sGoRWUaYDdIrCDSdCZ
   SdWUWTLc1tAXsfyUvX9Z3bJ9eYZsQNzUPV9pB+JoTffCl1huKhhbkrgyO
   LHO3LNFUIjsOwBjoCIqyhkAVgtM6KfyKpXgbT5RK8hGDQUJ9jHFoTKJu+
   3YOq/b8xQO3P+GM64u2vm/XvdjiDxpfY6DL8dAWB/QirXjIp3AwvTirm+
   A==;
X-CSE-ConnectionGUID: GHnWf02CQ3mNLcw8AKLkdg==
X-CSE-MsgGUID: vlWiZuvOQgmBplEWkLnI+A==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7134066"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7134066"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:26:12 -0800
X-CSE-ConnectionGUID: rMPjx8NWQq2DKq8BULL9hA==
X-CSE-MsgGUID: Uo9BGkCVRaamwsgyKBLSPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21324329"
Received: from timelab-spr11.jf.intel.com ([10.166.4.187])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 21:26:11 -0800
From: Christopher S M Hall <christopher.s.hall@intel.com>
Date: Fri, 25 Dec 2026 05:12:38 +0000
Subject: [PATCH RFC net-next 09/10] docs: net: Document
 SOF_TIMESTAMPING_BIND_CLOCKID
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
Message-Id: <20261225-auxclock_v3_netnext-v1-9-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
In-Reply-To: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
 John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Jason Xing <kerneljasonxing@gmail.com>, 
 Andrew Lunn <andrew@lunn.ch>, Matthieu Baerts <matttbe@kernel.org>, 
 Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, 
 netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Christopher S M Hall <christopher.s.hall@intel.com>
X-Mailer: b4 0.15.2

Document SOF_TIMESTAMPING_BIND_CLOCKID and struct
so_timestamping_clockid in Documentation/networking/timestamping.rst,
covering supported clocks, socket types, error conditions, receive
counter conversion, transmit and fallback semantics, and interaction
with SO_TIMESTAMP[NS] and SIOCGSTAMP[NS].

Also document bound-clock behavior for PACKET_MMAP RX_RING, TX_RING, and
TPACKET_V3 block headers in Documentation/networking/packet_mmap.rst.

Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
---
 Documentation/networking/packet_mmap.rst  | 13 ++++++++++
 Documentation/networking/timestamping.rst | 40 +++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)

diff --git a/Documentation/networking/packet_mmap.rst b/Documentation/networking/packet_mmap.rst
index 02370786e77b..f451db93ac5f 100644
--- a/Documentation/networking/packet_mmap.rst
+++ b/Documentation/networking/packet_mmap.rst
@@ -1052,6 +1052,19 @@ RX_RING, if neither is set (i.e. PACKET_TIMESTAMP is not set), then a
 software fallback was invoked *within* PF_PACKET's processing code (less
 precise).
 
+If the socket is bound to a clock with SOF_TIMESTAMPING_BIND_CLOCKID (see
+Documentation/networking/timestamping.rst), the RX_RING timestamps are in
+that clock. If receive timestamps are requested (SOF_TIMESTAMPING_RX_SOFTWARE
+or SO_TIMESTAMP[NS]), they are converted from the time the packet entered the
+kernel; otherwise the software fallback reads the bound clock. A packet whose
+timestamp cannot be converted has zero in tp_sec and tp_{n,u}sec and no
+TP_STATUS_TS_* bit. TPACKET_V3 block timestamps use the
+clock bound when the block is opened, so set the option before the ring is
+created. A TX_RING frame gets a software timestamp in the bound clock if the
+driver calls skb_tx_timestamp(), SOF_TIMESTAMPING_TX_SOFTWARE is set without
+SOF_TIMESTAMPING_OPT_TSONLY and PACKET_TIMESTAMP includes
+SOF_TIMESTAMPING_SOFTWARE.
+
 Getting timestamps for the TX_RING works as follows: i) fill the ring frames,
 ii) call sendto() e.g. in blocking mode, iii) wait for status of relevant
 frames to be updated resp. the frame handed over to the application, iv) walk
diff --git a/Documentation/networking/timestamping.rst b/Documentation/networking/timestamping.rst
index 2162c4f2b28a..73d265082e4a 100644
--- a/Documentation/networking/timestamping.rst
+++ b/Documentation/networking/timestamping.rst
@@ -306,6 +306,46 @@ SOF_TIMESTAMPING_OPT_RX_FILTER:
   dependent on other sockets. This flag isolates the socket for more
   deterministic behavior.
 
+SOF_TIMESTAMPING_BIND_CLOCKID:
+  Report the software timestamps of the socket in the clock selected by
+  the bind_clockid field instead of CLOCK_REALTIME. The clock is
+  CLOCK_REALTIME or one of CLOCK_AUX0 to CLOCK_AUX7. The flag requires
+  SOF_TIMESTAMPING_RX_SOFTWARE or SOF_TIMESTAMPING_TX_SOFTWARE and the
+  option has to be passed as a full struct so_timestamping_clockid::
+
+    struct so_timestamping_clockid tsc = {
+            .flags = SOF_TIMESTAMPING_RX_SOFTWARE |
+                     SOF_TIMESTAMPING_TX_SOFTWARE |
+                     SOF_TIMESTAMPING_SOFTWARE |
+                     SOF_TIMESTAMPING_BIND_CLOCKID,
+            .bind_clockid = CLOCK_AUX0,
+    };
+    err = setsockopt(fd, SOL_SOCKET, SO_TIMESTAMPING, &tsc, sizeof(tsc));
+
+  The call fails with EINVAL if the clock is neither CLOCK_REALTIME nor
+  an AUX clock, with ENODEV if the AUX clock is not valid and with
+  EOPNOTSUPP if the current clocksource cannot be converted or the
+  socket is not a TCP, UDP, MPTCP or raw socket over AF_INET or
+  AF_INET6, or an AF_PACKET socket.
+
+  Receive timestamps are the clocksource counter captured when the
+  packet entered the kernel, converted into the bound clock when the
+  packet is queued to the socket. Transmit timestamps are read from the
+  bound clock when they are generated. A timestamp that was taken but
+  cannot be converted, for example because the clock became invalid or
+  the system clocksource changed in between, is not reported. Where the
+  stack fills in a missing timestamp of an unbound socket with the
+  current CLOCK_REALTIME (SO_TIMESTAMP[NS], SIOCGSTAMP[NS] and the
+  PF_PACKET RX_RING), a bound socket gets the current time of the bound
+  clock instead. The stack never falls back to another clock.
+
+  Like SOF_TIMESTAMPING_RX_SOFTWARE, SO_TIMESTAMP[NS] and SIOCGSTAMP[NS]
+  request receive timestamps of a bound socket in the bound clock. They
+  fail with ENODEV or EOPNOTSUPP under the same conditions as the bind.
+  getsockopt(SO_TIMESTAMPING) returns bind_clockid if the flag is set
+  and the buffer is large enough. Hardware timestamps are not
+  affected.
+
 New applications are encouraged to pass SOF_TIMESTAMPING_OPT_ID to
 disambiguate timestamps and SOF_TIMESTAMPING_OPT_TSONLY to operate
 regardless of the setting of sysctl net.core.tstamp_allow_data.

-- 
2.34.1

