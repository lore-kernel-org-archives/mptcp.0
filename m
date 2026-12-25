Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176367;
	b=DfOUcrb7jFr8/EY3rp0ZdOOsfkCd1Q1mUB2P8q0UcNKs+cSuGQ/NKFnw8GwXSvyhvxPc
	 Dy9rkC2dN37P5h//sAp0sWoTASsxIIka8VIy5Vx+tLgrz/Gq8CIBsHQ9o2VSP8E1sUkNr
	 /AdBEZo0S9DuQGBaaTXgEKUBnaFe0x53915QLEy+wy3DqM0/udqzN9UlINJPHIftAHyc0
	 oyzr8B0WvLSg6C3lNR+/ntgRofpaHEnDTaYkytCbNT7d4Al+QZ2IQp4r/3jlagI4aXR/n
	 MkLbKieXQrLU6a2z7U7mBBHJbQb8GXfPIUmTWYCeVkJhGf2n/rX9DRs5E+4VBLglhZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176367;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=FpC+G/NNKHQGTCQDxLIY9Nyhd9M6SAyTg4E+iBz1WSY=;
	b=xmjhNvlGwIzB0uTUyZjbrE/ysvcCfDWUSsFaowKq/dtYvl1mU1VUwP0wh7WXa55ux4x6
	 fr+WTPSBC7cx4L62K1TprBPmW34Jf71O1cungsUmWFa/yhPtS6NO6GSK/qNIixM19Q+Pm
	 JNJN3ZhCEtwXtIArr8pBAtDuta4pFPFQAacRNO0fA/tFDk0TLFoyYRWXJNP+jJTW2yPk/
	 /evx7NzJ86ZxnOeZq5nHGy2FK99Fpa/iCiAa+9dF9hU9mZUVdnjNyChRGkVRzhYYf/uXv
	 FOqiPSWzD2vQYuYs1lhWSOYWSg+FCXwCSfyPEPg6NpfibfArRnXpGna+AuzG11hMhcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IzvrWGBD;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0374B606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 05:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0374B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IzvrWGBD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798176366; x=1829712366;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=FpC+G/NNKHQGTCQDxLIY9Nyhd9M6SAyTg4E+iBz1WSY=;
  b=IzvrWGBDqgBAFIM1EYi7xBx4ugDxW9IU6lVPJ2LUobJ9ALpkfWxhNVIQ
   yrHofdpj1n7ALwI7wx7O64ij9mghFxAwJ8CXopzSZh+IGWV6FAI7FJ95z
   pDte7/j64M/EPTGBjJM+iXNfitKSMrC9b3lIe5pBTPk+R/Oz1D8x69zpQ
   ECRcaa62PAKvXF3kmR9TJu7J5pO7xNgfmlaQnOA3GXmP17zSAUFku8ZpA
   Zjn4x+s4nASVTCJhUu0Lf+og5V37biLzzuxZUVTHCaSL29aLIMvyNDHCv
   JeaNtLdgHiEFVUiECRhF0BllU55lRZiRtZl6T7gquRDeQYBTSYIGv5a6l
   w==;
X-CSE-ConnectionGUID: AIzhFCSwSVe5WjZk0GsRGw==
X-CSE-MsgGUID: oOcDqMV/Ttmlol7EUryoYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7133967"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7133967"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:26:05 -0800
X-CSE-ConnectionGUID: lAC0SfNoSnaajHKY2jp7Vw==
X-CSE-MsgGUID: Hs41CxjUTAS8qt1Q7Gehew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21324273"
Received: from timelab-spr11.jf.intel.com ([10.166.4.187])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 21:26:05 -0800
From: Christopher S M Hall <christopher.s.hall@intel.com>
Subject: [PATCH RFC net-next 00/10] Add support for software timestamping
 using auxiliary clocks
Date: Fri, 25 Dec 2026 05:12:29 +0000
Message-Id: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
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
X-B4-Tracking: v=1; b=H4sIAD37LWsC/yWMQQqDMBBFryKzNtCMRqRbwQO4LUXSOG3HlliSK
 AHx7k3a5fu8/3bw5Jg8nIsdHG3sebEJZFmAeWr7IMFTYsATNhJRCb1G817Ma9yq0VKwFIOoVVs
 3UlWTbhHS8+PozvFXvcDQd3lLrsgyXP+CX28zmZDbcBxfhsrMKogAAAA=
X-Change-ID: 20261225-auxclock_v3_netnext-45846153da82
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

Please provide feedback on the proposed socket interface and
timestamp implementation. The patchset adds support for
software timestamping using auxiliary clocks. The primary users
are time synchronization daemons like PTP4L or Chrony.

POSIX auxiliary clocks (CLOCK_AUX0..CLOCK_AUX7) allow user space to
maintain independent time bases. AUX clocks are unrelated to
CLOCK_REALTIME and use an independent timekeeper.  Auxiliary
time-bases are typically used with PTP and propagated using a
non-default (!=0) PTP/gPTP domain.  The PHC interface currently
supports AUX clocks with hardware timestamping, but software
timestamping with AUX clocks is not supported.  The standard API for
software timestamps generated via SO_TIMESTAMPING, SO_TIMESTAMP[NS],
SIOCGSTAMP[NS], and PF_PACKET rings support CLOCK_REALTIME only.

This series adds SOF_TIMESTAMPING_BIND_CLOCKID and struct
so_timestamping_clockid to bind a socket's software timestamps to
CLOCK_REALTIME or one of CLOCK_AUX0..CLOCK_AUX7:

- Ingress capture: Because the destination socket is not yet known when
  a packet enters the stack, swtstamp_set() (guarded by a dedicated
  static key, swtstamp_needed_key) records a 60-bit clocksource cycle
  counter and 4-bit clocksource ID in skb->swtstamp via the new
  ktime_get_system_counterval() helper.
- Snapshot history and static key hysteresis: Active target clocks
  maintain two rolling system_time_snapshot entries refreshed every
  125 ms by delayed work. Acquiring an existing clock reference and
  releasing one are lock-free. swtstamp_needed_key is disabled only
  after two consecutive idle periods to prevent static key patching
  churn across short-lived sockets, and bound sockets do not enable
  netstamp_needed_key.
- Per-socket conversion and strict clock isolation: Once a packet
  reaches an exclusively owned receive path (IPv4/IPv6 TCP, UDP, MPTCP,
  RAW, and AF_PACKET recvmsg/RX_RING), skb->swtstamp is converted into
  sk->sk_swtstamp_clockid via get_device_system_crosststamp(). Transmit
  software timestamps (including PF_PACKET TX_RING zerocopy completions)
  and missing-timestamp fallbacks read the bound clock directly. If
  conversion fails (e.g. an AUX clock was disabled or the system
  clocksource changed), no timestamp is reported; a bound socket never
  falls back to another clock.

struct sk_buff layout on x86_64:
  skb->swtstamp sits at offset 184 (end of cacheline 2) with no added
  holes; struct sk_buff grows from 232 to 240 bytes (4 cachelines),
  struct skb_shared_info remains 320 bytes, and struct sk_buff_fclones
  grows from 472 to 488 bytes (8 cachelines).

Series structure:
  Patch 1 fixes a pre-existing NULL dereference on skb_clone() failure
    in __skb_tstamp_tx().
  Patch 2 adds ktime_get_system_counterval() in kernel/time/.
  Patches 3-5 add skb->swtstamp capture, the per-clock snapshot registry
    and crosststamp conversion, and centralized netstamp key accounting.
  Patch 6 introduces the SOF_TIMESTAMPING_BIND_CLOCKID UAPI, socket
    lifecycle handling, and TX software timestamping.
  Patches 7-8 wire up AF_INET/AF_INET6 (TCP, UDP, MPTCP, RAW) and
    AF_PACKET (recvmsg, TPACKET_V1..V3 RX_RING, TX_RING).
  Patches 9-10 add documentation and kselftests.

Christopher S M Hall (10):
  net: skbuff: Check skb_clone() result in __skb_tstamp_tx()
  timekeeping: Add ktime_get_system_counterval()
  net: Capture system counter in sk_buff for software timestamps
  net: Add clock registry and counter conversion for software timestamps
  net: sock: Centralize netstamp static key accounting
  net: Add SOF_TIMESTAMPING_BIND_CLOCKID socket option and TX support
  inet: Support SOF_TIMESTAMPING_BIND_CLOCKID on TCP, UDP, MPTCP, and
    RAW
  packet: Support SOF_TIMESTAMPING_BIND_CLOCKID
  docs: net: Document SOF_TIMESTAMPING_BIND_CLOCKID
  selftests: net: Add SOF_TIMESTAMPING_BIND_CLOCKID tests

 Documentation/networking/packet_mmap.rst      |   13 +
 Documentation/networking/timestamping.rst     |   40 +
 include/linux/netdevice.h                     |   17 +
 include/linux/skbuff.h                        |   14 +
 include/linux/timekeeping.h                   |    5 +-
 include/net/sock.h                            |   76 +-
 include/uapi/linux/net_tstamp.h               |   19 +-
 kernel/time/timekeeping.c                     |   17 +
 net/core/dev.c                                |  258 +++
 net/core/gro.c                                |    3 +
 net/core/skbuff.c                             |   43 +-
 net/core/sock.c                               |  229 +-
 net/ethtool/common.c                          |    1 +
 net/ipv4/raw.c                                |    1 +
 net/ipv4/tcp_ipv4.c                           |    2 +
 net/ipv4/udp.c                                |    1 +
 net/ipv6/raw.c                                |    1 +
 net/ipv6/tcp_ipv6.c                           |    2 +
 net/ipv6/udp.c                                |    1 +
 net/mptcp/sockopt.c                           |   17 +-
 net/packet/af_packet.c                        |   86 +-
 net/socket.c                                  |   12 +-
 tools/testing/selftests/net/.gitignore        |    1 +
 tools/testing/selftests/net/Makefile          |    1 +
 tools/testing/selftests/net/config            |    1 +
 .../net/so_timestamping_bind_clockid.c        | 1841 +++++++++++++++++
 26 files changed, 2612 insertions(+), 90 deletions(-)
 create mode 100644 tools/testing/selftests/net/so_timestamping_bind_clockid.c

base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.34.1

Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>

---
Christopher S M Hall (10):
      net: skbuff: Check skb_clone() result in __skb_tstamp_tx()
      timekeeping: Add ktime_get_system_counterval()
      net: Capture system counter in sk_buff for software timestamps
      net: Add clock registry and counter conversion for software timestamps
      net: sock: Centralize netstamp static key accounting
      net: Add SOF_TIMESTAMPING_BIND_CLOCKID socket option and TX support
      inet: Support SOF_TIMESTAMPING_BIND_CLOCKID on TCP, UDP, MPTCP, and RAW
      packet: Support SOF_TIMESTAMPING_BIND_CLOCKID
      docs: net: Document SOF_TIMESTAMPING_BIND_CLOCKID
      selftests: net: Add SOF_TIMESTAMPING_BIND_CLOCKID tests

 Documentation/networking/packet_mmap.rst           |   13 +
 Documentation/networking/timestamping.rst          |   40 +
 include/linux/netdevice.h                          |   17 +
 include/linux/skbuff.h                             |   14 +
 include/linux/timekeeping.h                        |    5 +-
 include/net/sock.h                                 |   76 +-
 include/uapi/linux/net_tstamp.h                    |   19 +-
 kernel/time/timekeeping.c                          |   17 +
 net/core/dev.c                                     |  258 +++
 net/core/gro.c                                     |    3 +
 net/core/skbuff.c                                  |   43 +-
 net/core/sock.c                                    |  229 ++-
 net/ethtool/common.c                               |    1 +
 net/ipv4/raw.c                                     |    1 +
 net/ipv4/tcp_ipv4.c                                |    2 +
 net/ipv4/udp.c                                     |    1 +
 net/ipv6/raw.c                                     |    1 +
 net/ipv6/tcp_ipv6.c                                |    2 +
 net/ipv6/udp.c                                     |    1 +
 net/mptcp/sockopt.c                                |   17 +-
 net/packet/af_packet.c                             |   86 +-
 net/socket.c                                       |   12 +-
 tools/testing/selftests/net/.gitignore             |    1 +
 tools/testing/selftests/net/Makefile               |    1 +
 tools/testing/selftests/net/config                 |    1 +
 .../selftests/net/so_timestamping_bind_clockid.c   | 1841 ++++++++++++++++++++
 26 files changed, 2612 insertions(+), 90 deletions(-)
---
base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
change-id: 20261225-auxclock_v3_netnext-45846153da82

Best regards,
--  
Christopher S M Hall <christopher.s.hall@intel.com>

