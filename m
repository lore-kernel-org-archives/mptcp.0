Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798783312;
	b=rgUcUw12K27JCbBx5w/XEr9H7FKoM5y7H5Q2nRsvSRAZGJOSN9Z0Nn+5ebWybGh5piji
	 /2fpTaBZtma1UwG5uG0tzpNrxy3AIk0DBlXKs1j8HIKB8kJBKV4Vhv7lTntFHAh5f9XDs
	 tyjaDcsDUdSKdmCfaXIs368f4A6p8HSuT442T9Eupf7NmbDcAetz/l23RH3QLln54gcpb
	 bdv2D9bNTpsA+ICJDmf8CCBepSeTB9PRDx8zLwOt1JFCWMd/S4HfXkcAPFuIB93ROgJ3k
	 KEoQ+sBsDPaeQZbN3jtPgAKGW2puib7oIX1Xo5hAco/rUoa3LRIeEqPd1nbOAQIGzXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783312;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=PaMuUxKZlEXTs3l2XMTU4QM927pBrXQbLDFWwk+EvKc=;
	b=auamiISbNIpURvtz7/O3/dZK9JqJdnB8m1jiSOAWtTiZGi73+1AxV6Xd4AYa44u/wYwq
	 1cxzp4k0lJxe6MYfL6DzPAS9DyQqiikI3Se/af+G8NkfVE/c/1b6RDjQd5QQgWAu/1KIJ
	 E815/kXjazAqihAsw2u5mWp0kZR7TSvAC0Ys0ciJ/BQYG3DTB8/mhmwkppAwBHoE14t/k
	 /1tww4372hFs7LjCYrxYGZPyXSOohsvAsiMYm5330XMA+ky8L+5ceRY0qKsu5L2nfxawB
	 Q3fcJhNMIRpnM9kbZnAftoMUMt2V0wqc9edLhjGnY62foof2KoF6QslCX/gsJyWM//Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mpiricsoftware.com;
	spf=pass smtp.mailfrom=mpiricsoftware.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
Received: from sender5-pp-e108.zoho.com (sender5-pp-e108.zoho.com [165.173.182.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36638606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 06:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36638606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mpiricsoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mpiricsoftware.com
ARC-Seal: i=1; a=rsa-sha256; t=1798783309; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=U1iwe+NrJ8/9F9m5RB//o+agiD67DXEecoaHx9kiBMfYcIPnWQK/n1T2e/HG+T6EkgCkog/h3BJipymp5kA806xWAkUcvQ0J2HJB93+K2j3si6Xh0gqTPF/rD9jQdmAlL1jdQBfG5AxEenbuSOS1aypegTYM6hb3+5z5E4KViT0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798783309; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=PaMuUxKZlEXTs3l2XMTU4QM927pBrXQbLDFWwk+EvKc=; 
	b=FPqU4Y7Mapt4M9pdk4LrkmZhawmDQIe1yqgaNBiKauW3L5TC39chNDiCCEgAxKwYkhSGm+057j6Q8VrxfwbSu/AnmIDm6gLjJBgSpOSN0jYsyzF92dC1Rr2Bqn4MDzIg8fthtfiQ8phJbWReAu7/pPpw5AG5HDCc5ddC/CznSHE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=mpiricsoftware.com;
	spf=pass  smtp.mailfrom=kalpan.jani@mpiricsoftware.com;
	dmarc=pass header.from=<kalpan.jani@mpiricsoftware.com>
DKIM-Signature: a=rsa-sha256; b=EDKmm/acv2oQOKGIb1DrFHRUly/ATCl4SER9rEno5sJkMkKT6WkH30NEmvcEdVUQYrcORfVPyKjjYit/ksVgtbAnTS4tejgyNqp9UM6C0NDrWsTdKbPusMxA9WmrmkJ505V2tf9GgooEprzyt8AWryfnYYmPJZG6AIBjbu1hC9A=; c=relaxed/relaxed; s=mpiric; d=mpiricsoftware.com; v=1; bh=PaMuUxKZlEXTs3l2XMTU4QM927pBrXQbLDFWwk+EvKc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798783306598554.0488054926717;
	Thu, 31 Dec 2026 22:01:46 -0800 (PST)
From: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
To: mptcp@lists.linux.dev
Cc: shardul.b@mpiricsoftware.com,
	janak@mpiric.us,
	kalpanjani009@gmail.com,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Subject: [PATCH mptcp-next v11 2/2] selftests: mptcp: bpf: exercise the subflow avoid flag
Date: Fri,  1 Jan 2027 11:31:05 +0530
Message-ID: <20270101060105.465640-3-kalpan.jani@mpiricsoftware.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101060105.465640-1-kalpan.jani@mpiricsoftware.com>
References: <20270101060105.465640-1-kalpan.jani@mpiricsoftware.com>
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
X-ZohoMailClient: External

Add a BPF scheduler selftest for scheduler-controlled subflow
avoidance.

Verify the selected paths using MPTCP_FULL_INFO statistics and
check that traffic is sent over the preferred subflow while the
avoided subflow carries no data.

Signed-off-by: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
---
 tools/include/uapi/linux/mptcp.h              | 141 +++++++++++
 tools/include/uapi/linux/mptcp_pm.h           | 153 +++++++++++
 tools/testing/selftests/bpf/network_helpers.c | 237 +++++++++++++++++-
 tools/testing/selftests/bpf/network_helpers.h |  16 ++
 .../testing/selftests/bpf/prog_tests/mptcp.c  |  77 ++++--
 .../selftests/bpf/progs/mptcp_bpf_avoid.c     |  40 +++
 6 files changed, 641 insertions(+), 23 deletions(-)
 create mode 100644 tools/include/uapi/linux/mptcp.h
 create mode 100644 tools/include/uapi/linux/mptcp_pm.h
 create mode 100644 tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c

diff --git a/tools/include/uapi/linux/mptcp.h b/tools/include/uapi/linux/mptcp.h
new file mode 100644
index 0000000000000..3b4eff9997660
--- /dev/null
+++ b/tools/include/uapi/linux/mptcp.h
@@ -0,0 +1,141 @@
+/* SPDX-License-Identifier: GPL-2.0+ WITH Linux-syscall-note */
+#ifndef _MPTCP_H
+#define _MPTCP_H
+
+#include <netinet/in.h>		/* for sockaddr_in and sockaddr_in6	*/
+#include <sys/socket.h>		/* for struct sockaddr			*/
+
+#include <linux/const.h>
+#include <linux/types.h>
+#include <linux/in.h>		/* for sockaddr_in			*/
+#include <linux/in6.h>		/* for sockaddr_in6			*/
+#include <linux/socket.h>	/* for sockaddr_storage and sa_family	*/
+
+#define MPTCP_SUBFLOW_FLAG_MCAP_REM		_BITUL(0)
+#define MPTCP_SUBFLOW_FLAG_MCAP_LOC		_BITUL(1)
+#define MPTCP_SUBFLOW_FLAG_JOIN_REM		_BITUL(2)
+#define MPTCP_SUBFLOW_FLAG_JOIN_LOC		_BITUL(3)
+#define MPTCP_SUBFLOW_FLAG_BKUP_REM		_BITUL(4)
+#define MPTCP_SUBFLOW_FLAG_BKUP_LOC		_BITUL(5)
+#define MPTCP_SUBFLOW_FLAG_FULLY_ESTABLISHED	_BITUL(6)
+#define MPTCP_SUBFLOW_FLAG_CONNECTED		_BITUL(7)
+#define MPTCP_SUBFLOW_FLAG_MAPVALID		_BITUL(8)
+#define MPTCP_SUBFLOW_FLAG_AVOID		_BITUL(9)
+
+#define MPTCP_PM_CMD_GRP_NAME	"mptcp_pm_cmds"
+#define MPTCP_PM_EV_GRP_NAME	"mptcp_pm_events"
+
+#include <linux/mptcp_pm.h>
+
+#define MPTCP_INFO_FLAG_FALLBACK		_BITUL(0)
+#define MPTCP_INFO_FLAG_REMOTE_KEY_RECEIVED	_BITUL(1)
+
+#define MPTCP_PM_EV_FLAG_DENY_JOIN_ID0		_BITUL(0)
+#define MPTCP_PM_EV_FLAG_SERVER_SIDE		_BITUL(1)
+
+#define MPTCP_PM_ADDR_FLAG_SIGNAL		_BITUL(0)
+#define MPTCP_PM_ADDR_FLAG_SUBFLOW		_BITUL(1)
+#define MPTCP_PM_ADDR_FLAG_BACKUP		_BITUL(2)
+#define MPTCP_PM_ADDR_FLAG_FULLMESH		_BITUL(3)
+#define MPTCP_PM_ADDR_FLAG_IMPLICIT		_BITUL(4)
+#define MPTCP_PM_ADDR_FLAG_LAMINAR		_BITUL(5)
+#define MPTCP_PM_ADDR_FLAGS_MASK		GENMASK(5, 0)
+
+struct mptcp_info {
+	__u8	mptcpi_subflows;
+	#define mptcpi_extra_subflows mptcpi_subflows
+	__u8	mptcpi_add_addr_signal;
+	__u8	mptcpi_add_addr_accepted;
+	__u8	mptcpi_subflows_max;
+	#define mptcpi_limit_extra_subflows mptcpi_subflows_max
+	__u8	mptcpi_add_addr_signal_max;
+	#define mptcpi_endp_signal_max mptcpi_add_addr_signal_max
+	__u8	mptcpi_add_addr_accepted_max;
+	#define mptcpi_limit_add_addr_accepted mptcpi_add_addr_accepted_max
+	/* 16-bit hole that can no longer be filled */
+	__u32	mptcpi_flags;
+	__u32	mptcpi_token;
+	__u64	mptcpi_write_seq;
+	__u64	mptcpi_snd_una;
+	__u64	mptcpi_rcv_nxt;
+	__u8	mptcpi_local_addr_used;
+	__u8	mptcpi_local_addr_max;
+	#define mptcpi_endp_subflow_max mptcpi_local_addr_max
+	__u8	mptcpi_csum_enabled;
+	/* 8-bit hole that can no longer be filled */
+	__u32	mptcpi_retransmits;
+	__u64	mptcpi_bytes_retrans;
+	__u64	mptcpi_bytes_sent;
+	__u64	mptcpi_bytes_received;
+	__u64	mptcpi_bytes_acked;
+	__u8	mptcpi_subflows_total;
+	__u8	mptcpi_endp_laminar_max;
+	__u8	mptcpi_endp_fullmesh_max;
+	__u8	reserved;
+	__u32	mptcpi_last_data_sent;
+	__u32	mptcpi_last_data_recv;
+	__u32	mptcpi_last_ack_recv;
+};
+
+/* MPTCP Reset reason codes, rfc8684 */
+#define MPTCP_RST_EUNSPEC	0
+#define MPTCP_RST_EMPTCP	1
+#define MPTCP_RST_ERESOURCE	2
+#define MPTCP_RST_EPROHIBIT	3
+#define MPTCP_RST_EWQ2BIG	4
+#define MPTCP_RST_EBADPERF	5
+#define MPTCP_RST_EMIDDLEBOX	6
+
+struct mptcp_subflow_data {
+	__u32		size_subflow_data;		/* size of this structure in userspace */
+	__u32		num_subflows;			/* must be 0, set by kernel */
+	__u32		size_kernel;			/* must be 0, set by kernel */
+	__u32		size_user;			/* size of one element in data[] */
+} __attribute__((aligned(8)));
+
+struct mptcp_subflow_addrs {
+	union {
+		__kernel_sa_family_t sa_family;
+		struct sockaddr sa_local;
+		struct sockaddr_in sin_local;
+		struct sockaddr_in6 sin6_local;
+		struct __kernel_sockaddr_storage ss_local;
+	};
+	union {
+		struct sockaddr sa_remote;
+		struct sockaddr_in sin_remote;
+		struct sockaddr_in6 sin6_remote;
+		struct __kernel_sockaddr_storage ss_remote;
+	};
+};
+
+struct mptcp_subflow_info {
+	__u32				id;
+	struct mptcp_subflow_addrs	addrs;
+};
+
+struct mptcp_full_info {
+	__u32		size_tcpinfo_kernel;	/* must be 0, set by kernel */
+	__u32		size_tcpinfo_user;
+	__u32		size_sfinfo_kernel;	/* must be 0, set by kernel */
+	__u32		size_sfinfo_user;
+	__u32		num_subflows;		/* must be 0, set by kernel (real subflow count) */
+	__u32		size_arrays_user;	/* max subflows that userspace is interested in;
+						 * the buffers at subflow_info/tcp_info
+						 * are respectively at least:
+						 *  size_arrays * size_sfinfo_user
+						 *  size_arrays * size_tcpinfo_user
+						 * bytes wide
+						 */
+	__aligned_u64		subflow_info;
+	__aligned_u64		tcp_info;
+	struct mptcp_info	mptcp_info;
+};
+
+/* MPTCP socket options */
+#define MPTCP_INFO		1
+#define MPTCP_TCPINFO		2
+#define MPTCP_SUBFLOW_ADDRS	3
+#define MPTCP_FULL_INFO		4
+
+#endif /* _MPTCP_H */
diff --git a/tools/include/uapi/linux/mptcp_pm.h b/tools/include/uapi/linux/mptcp_pm.h
new file mode 100644
index 0000000000000..6e38dfc9f258c
--- /dev/null
+++ b/tools/include/uapi/linux/mptcp_pm.h
@@ -0,0 +1,153 @@
+/* SPDX-License-Identifier: ((GPL-2.0 WITH Linux-syscall-note) OR BSD-3-Clause) */
+/* Do not edit directly, auto-generated from: */
+/*	Documentation/netlink/specs/mptcp_pm.yaml */
+/* YNL-GEN uapi header */
+/* To regenerate run: tools/net/ynl/ynl-regen.sh */
+
+#ifndef _LINUX_MPTCP_PM_H
+#define _LINUX_MPTCP_PM_H
+
+#define MPTCP_PM_NAME	"mptcp_pm"
+#define MPTCP_PM_VER	1
+
+/**
+ * enum mptcp_event_type - Netlink MPTCP event types
+ * @MPTCP_EVENT_UNSPEC: unused event
+ * @MPTCP_EVENT_CREATED: A new MPTCP connection has been created. It is the
+ *   good time to allocate memory and send ADD_ADDR if needed. Depending on the
+ *   traffic-patterns it can take a long time until the MPTCP_EVENT_ESTABLISHED
+ *   is sent. Attributes: token, family, saddr4 | saddr6, daddr4 | daddr6,
+ *   sport, dport, [server-side], [flags].
+ * @MPTCP_EVENT_ESTABLISHED: A MPTCP connection is established (can start new
+ *   subflows). Attributes: token, family, saddr4 | saddr6, daddr4 | daddr6,
+ *   sport, dport, [server-side], [flags].
+ * @MPTCP_EVENT_CLOSED: A MPTCP connection has stopped. Attribute: token.
+ * @MPTCP_EVENT_ANNOUNCED: A new address has been announced by the peer.
+ *   Attributes: token, rem_id, family, daddr4 | daddr6 [, dport].
+ * @MPTCP_EVENT_REMOVED: An address has been lost by the peer. Attributes:
+ *   token, rem_id.
+ * @MPTCP_EVENT_SUB_ESTABLISHED: A new subflow has been established. 'error'
+ *   should not be set. Attributes: token, family, loc_id, rem_id, saddr4 |
+ *   saddr6, daddr4 | daddr6, sport, dport, backup, if-idx [, error].
+ * @MPTCP_EVENT_SUB_CLOSED: A subflow has been closed. An error (copy of
+ *   sk_err) could be set if an error has been detected for this subflow.
+ *   Attributes: token, family, loc_id, rem_id, saddr4 | saddr6, daddr4 |
+ *   daddr6, sport, dport, backup, if-idx [, error].
+ * @MPTCP_EVENT_SUB_PRIORITY: The priority of a subflow has changed. 'error'
+ *   should not be set. Attributes: token, family, loc_id, rem_id, saddr4 |
+ *   saddr6, daddr4 | daddr6, sport, dport, backup, if-idx [, error].
+ * @MPTCP_EVENT_LISTENER_CREATED: A new PM listener is created. Attributes:
+ *   family, sport, saddr4 | saddr6.
+ * @MPTCP_EVENT_LISTENER_CLOSED: A PM listener is closed. Attributes: family,
+ *   sport, saddr4 | saddr6.
+ */
+enum mptcp_event_type {
+	MPTCP_EVENT_UNSPEC,
+	MPTCP_EVENT_CREATED,
+	MPTCP_EVENT_ESTABLISHED,
+	MPTCP_EVENT_CLOSED,
+	MPTCP_EVENT_ANNOUNCED = 6,
+	MPTCP_EVENT_REMOVED,
+	MPTCP_EVENT_SUB_ESTABLISHED = 10,
+	MPTCP_EVENT_SUB_CLOSED,
+	MPTCP_EVENT_SUB_PRIORITY = 13,
+	MPTCP_EVENT_LISTENER_CREATED = 15,
+	MPTCP_EVENT_LISTENER_CLOSED,
+};
+
+enum {
+	MPTCP_PM_ADDR_ATTR_UNSPEC,
+	MPTCP_PM_ADDR_ATTR_FAMILY,
+	MPTCP_PM_ADDR_ATTR_ID,
+	MPTCP_PM_ADDR_ATTR_ADDR4,
+	MPTCP_PM_ADDR_ATTR_ADDR6,
+	MPTCP_PM_ADDR_ATTR_PORT,
+	MPTCP_PM_ADDR_ATTR_FLAGS,
+	MPTCP_PM_ADDR_ATTR_IF_IDX,
+
+	__MPTCP_PM_ADDR_ATTR_MAX
+};
+#define MPTCP_PM_ADDR_ATTR_MAX (__MPTCP_PM_ADDR_ATTR_MAX - 1)
+
+enum {
+	MPTCP_SUBFLOW_ATTR_UNSPEC,
+	MPTCP_SUBFLOW_ATTR_TOKEN_REM,
+	MPTCP_SUBFLOW_ATTR_TOKEN_LOC,
+	MPTCP_SUBFLOW_ATTR_RELWRITE_SEQ,
+	MPTCP_SUBFLOW_ATTR_MAP_SEQ,
+	MPTCP_SUBFLOW_ATTR_MAP_SFSEQ,
+	MPTCP_SUBFLOW_ATTR_SSN_OFFSET,
+	MPTCP_SUBFLOW_ATTR_MAP_DATALEN,
+	MPTCP_SUBFLOW_ATTR_FLAGS,
+	MPTCP_SUBFLOW_ATTR_ID_REM,
+	MPTCP_SUBFLOW_ATTR_ID_LOC,
+	MPTCP_SUBFLOW_ATTR_PAD,
+
+	__MPTCP_SUBFLOW_ATTR_MAX
+};
+#define MPTCP_SUBFLOW_ATTR_MAX (__MPTCP_SUBFLOW_ATTR_MAX - 1)
+
+enum {
+	MPTCP_PM_ENDPOINT_ADDR = 1,
+
+	__MPTCP_PM_ENDPOINT_MAX
+};
+#define MPTCP_PM_ENDPOINT_MAX (__MPTCP_PM_ENDPOINT_MAX - 1)
+
+enum {
+	MPTCP_PM_ATTR_UNSPEC,
+	MPTCP_PM_ATTR_ADDR,
+	MPTCP_PM_ATTR_RCV_ADD_ADDRS,
+	MPTCP_PM_ATTR_SUBFLOWS,
+	MPTCP_PM_ATTR_TOKEN,
+	MPTCP_PM_ATTR_LOC_ID,
+	MPTCP_PM_ATTR_ADDR_REMOTE,
+
+	__MPTCP_ATTR_AFTER_LAST
+};
+#define MPTCP_PM_ATTR_MAX (__MPTCP_ATTR_AFTER_LAST - 1)
+
+enum mptcp_event_attr {
+	MPTCP_ATTR_UNSPEC,
+	MPTCP_ATTR_TOKEN,
+	MPTCP_ATTR_FAMILY,
+	MPTCP_ATTR_LOC_ID,
+	MPTCP_ATTR_REM_ID,
+	MPTCP_ATTR_SADDR4,
+	MPTCP_ATTR_SADDR6,
+	MPTCP_ATTR_DADDR4,
+	MPTCP_ATTR_DADDR6,
+	MPTCP_ATTR_SPORT,
+	MPTCP_ATTR_DPORT,
+	MPTCP_ATTR_BACKUP,
+	MPTCP_ATTR_ERROR,
+	MPTCP_ATTR_FLAGS,
+	MPTCP_ATTR_TIMEOUT,
+	MPTCP_ATTR_IF_IDX,
+	MPTCP_ATTR_RESET_REASON,
+	MPTCP_ATTR_RESET_FLAGS,
+	MPTCP_ATTR_SERVER_SIDE,
+
+	__MPTCP_ATTR_MAX
+};
+#define MPTCP_ATTR_MAX (__MPTCP_ATTR_MAX - 1)
+
+enum {
+	MPTCP_PM_CMD_UNSPEC,
+	MPTCP_PM_CMD_ADD_ADDR,
+	MPTCP_PM_CMD_DEL_ADDR,
+	MPTCP_PM_CMD_GET_ADDR,
+	MPTCP_PM_CMD_FLUSH_ADDRS,
+	MPTCP_PM_CMD_SET_LIMITS,
+	MPTCP_PM_CMD_GET_LIMITS,
+	MPTCP_PM_CMD_SET_FLAGS,
+	MPTCP_PM_CMD_ANNOUNCE,
+	MPTCP_PM_CMD_REMOVE,
+	MPTCP_PM_CMD_SUBFLOW_CREATE,
+	MPTCP_PM_CMD_SUBFLOW_DESTROY,
+
+	__MPTCP_PM_CMD_AFTER_LAST
+};
+#define MPTCP_PM_CMD_MAX (__MPTCP_PM_CMD_AFTER_LAST - 1)
+
+#endif /* _LINUX_MPTCP_PM_H */
diff --git a/tools/testing/selftests/bpf/network_helpers.c b/tools/testing/selftests/bpf/network_helpers.c
index 70c6e4271ca1e..3213f440fdc4b 100644
--- a/tools/testing/selftests/bpf/network_helpers.c
+++ b/tools/testing/selftests/bpf/network_helpers.c
@@ -3,13 +3,17 @@
 
 #include <errno.h>
 #include <stdbool.h>
+#include <stddef.h>
+#include <stdint.h>
 #include <stdio.h>
 #include <string.h>
 #include <unistd.h>
 #include <sched.h>
+#include <pthread.h>
 
 #include <arpa/inet.h>
 #include <sys/mount.h>
+#include <sys/socket.h>
 #include <sys/stat.h>
 #include <sys/types.h>
 #include <sys/un.h>
@@ -22,8 +26,12 @@
 
 #include <linux/ip.h>
 #include <netinet/udp.h>
-#include <netinet/tcp.h>
 #include <net/if.h>
+#include <linux/mptcp.h>
+
+#ifndef SOL_MPTCP
+#define SOL_MPTCP 284
+#endif
 
 #include "bpf_util.h"
 #include "network_helpers.h"
@@ -646,10 +654,69 @@ int get_socket_local_port(int sock_fd)
 	return -1;
 }
 
+/* Kernel TCP_INFO layout through tcpi_bytes_sent. */
+struct mptcp_tcp_info {
+	__u8 tcpi_state;
+	__u8 tcpi_ca_state;
+	__u8 tcpi_retransmits;
+	__u8 tcpi_probes;
+	__u8 tcpi_backoff;
+	__u8 tcpi_options;
+	__u8 tcpi_snd_wscale : 4, tcpi_rcv_wscale : 4;
+	__u8 tcpi_delivery_rate_app_limited : 1,
+	     tcpi_fastopen_client_fail : 2;
+	__u32 tcpi_rto;
+	__u32 tcpi_ato;
+	__u32 tcpi_snd_mss;
+	__u32 tcpi_rcv_mss;
+	__u32 tcpi_unacked;
+	__u32 tcpi_sacked;
+	__u32 tcpi_lost;
+	__u32 tcpi_retrans;
+	__u32 tcpi_fackets;
+	__u32 tcpi_last_data_sent;
+	__u32 tcpi_last_ack_sent;
+	__u32 tcpi_last_data_recv;
+	__u32 tcpi_last_ack_recv;
+	__u32 tcpi_pmtu;
+	__u32 tcpi_rcv_ssthresh;
+	__u32 tcpi_rtt;
+	__u32 tcpi_rttvar;
+	__u32 tcpi_snd_ssthresh;
+	__u32 tcpi_snd_cwnd;
+	__u32 tcpi_advmss;
+	__u32 tcpi_reordering;
+	__u32 tcpi_rcv_rtt;
+	__u32 tcpi_rcv_space;
+	__u32 tcpi_total_retrans;
+	__u64 tcpi_pacing_rate;
+	__u64 tcpi_max_pacing_rate;
+	__u64 tcpi_bytes_acked;
+	__u64 tcpi_bytes_received;
+	__u32 tcpi_segs_out;
+	__u32 tcpi_segs_in;
+	__u32 tcpi_notsent_bytes;
+	__u32 tcpi_min_rtt;
+	__u32 tcpi_data_segs_in;
+	__u32 tcpi_data_segs_out;
+	__u64 tcpi_delivery_rate;
+	__u64 tcpi_busy_time;
+	__u64 tcpi_rwnd_limited;
+	__u64 tcpi_sndbuf_limited;
+	__u32 tcpi_delivered;
+	__u32 tcpi_delivered_ce;
+	__u64 tcpi_bytes_sent;
+};
+
 struct send_recv_arg {
 	int		fd;
 	uint32_t	bytes;
 	int		stop;
+	struct mptcp_test_stats *stats;
+	pthread_mutex_t recv_mutex;
+	pthread_cond_t recv_cond;
+	bool recv_done;
+	int recv_err;
 };
 
 static void *send_recv_server(void *arg)
@@ -657,7 +724,7 @@ static void *send_recv_server(void *arg)
 	struct send_recv_arg *a = (struct send_recv_arg *)arg;
 	ssize_t nr_sent = 0, bytes = 0;
 	char batch[1500];
-	int err = 0, fd;
+	int err = 0, fd = -1;
 
 	fd = accept(a->fd, NULL, NULL);
 	while (fd == -1) {
@@ -691,32 +758,143 @@ static void *send_recv_server(void *arg)
 	}
 
 done:
-	if (fd >= 0)
+	if (fd >= 0) {
+		if (a->stats && !err) {
+			int wait_err;
+
+			wait_err = pthread_mutex_lock(&a->recv_mutex);
+			if (wait_err) {
+				err = -wait_err;
+			} else {
+				while (!a->recv_done) {
+					wait_err = pthread_cond_wait(&a->recv_cond,
+								     &a->recv_mutex);
+					if (wait_err) {
+						err = -wait_err;
+						break;
+					}
+				}
+
+				if (!err)
+					err = a->recv_err;
+
+				pthread_mutex_unlock(&a->recv_mutex);
+			}
+		}
+
+		if (a->stats && !err) {
+			struct mptcp_full_info mfi = {};
+			struct mptcp_subflow_info sfinfo[MAX_MPTCP_TEST_SUBFLOWS] = {};
+			struct mptcp_tcp_info tcp_info[MAX_MPTCP_TEST_SUBFLOWS] = {};
+
+			size_t tcp_info_size = offsetof(struct mptcp_tcp_info, tcpi_bytes_sent) +
+
+				       sizeof(tcp_info[0].tcpi_bytes_sent);
+			socklen_t optlen = sizeof(mfi);
+			unsigned int i;
+
+			mfi.size_tcpinfo_user = sizeof(tcp_info[0]);
+			mfi.size_sfinfo_user = sizeof(sfinfo[0]);
+			mfi.size_arrays_user = MAX_MPTCP_TEST_SUBFLOWS;
+			mfi.subflow_info = (uintptr_t)sfinfo;
+			mfi.tcp_info = (uintptr_t)tcp_info;
+
+			if (getsockopt(fd, SOL_MPTCP, MPTCP_FULL_INFO,
+				       &mfi, &optlen)) {
+				int saved_errno = errno;
+
+				err = -saved_errno;
+			} else if (mfi.num_subflows > MAX_MPTCP_TEST_SUBFLOWS) {
+				err = -E2BIG;
+			} else if (mfi.size_tcpinfo_kernel < tcp_info_size ||
+				   mfi.size_sfinfo_kernel < sizeof(sfinfo[0])) {
+				err = -EINVAL;
+			} else {
+				a->stats->num_subflows = mfi.num_subflows;
+
+				for (i = 0; i < mfi.num_subflows; i++) {
+					struct mptcp_subflow_test_stats *stats =
+						&a->stats->subflows[i];
+					int family = sfinfo[i].addrs.sa_family;
+
+					switch (family) {
+					case AF_INET:
+						memcpy(&stats->local_addr,
+						       &sfinfo[i].addrs.sin_local,
+						       sizeof(struct sockaddr_in));
+						memcpy(&stats->remote_addr,
+						       &sfinfo[i].addrs.sin_remote,
+						       sizeof(struct sockaddr_in));
+						break;
+					case AF_INET6:
+						memcpy(&stats->local_addr,
+						       &sfinfo[i].addrs.sin6_local,
+						       sizeof(struct sockaddr_in6));
+						memcpy(&stats->remote_addr,
+						       &sfinfo[i].addrs.sin6_remote,
+						       sizeof(struct sockaddr_in6));
+						break;
+					default:
+						err = -EAFNOSUPPORT;
+						break;
+					}
+
+					if (err)
+						break;
+
+					stats->bytes_sent = tcp_info[i].tcpi_bytes_sent;
+				}
+			}
+		}
+
 		close(fd);
+	}
+
 	if (err) {
 		WRITE_ONCE(a->stop, 1);
 		return ERR_PTR(err);
 	}
+
 	return NULL;
 }
 
-int send_recv_data(int lfd, int fd, uint32_t total_bytes)
+static int __send_recv_data(int lfd, int fd, uint32_t total_bytes,
+			    struct mptcp_test_stats *stats)
 {
 	ssize_t nr_recv = 0, bytes = 0;
 	struct send_recv_arg arg = {
 		.fd	= lfd,
 		.bytes	= total_bytes,
 		.stop	= 0,
+		.stats	= stats,
 	};
+	bool sync_initialized = false;
 	pthread_t srv_thread;
 	void *thread_ret;
 	char batch[1500];
 	int err = 0;
 
+	if (stats) {
+		err = pthread_mutex_init(&arg.recv_mutex, NULL);
+		if (err)
+			return -err;
+
+		err = pthread_cond_init(&arg.recv_cond, NULL);
+		if (err) {
+			pthread_mutex_destroy(&arg.recv_mutex);
+			return -err;
+		}
+		sync_initialized = true;
+	}
+
 	err = pthread_create(&srv_thread, NULL, send_recv_server, (void *)&arg);
 	if (err) {
 		log_err("Failed to pthread_create");
-		return err;
+		if (sync_initialized) {
+			pthread_cond_destroy(&arg.recv_cond);
+			pthread_mutex_destroy(&arg.recv_mutex);
+		}
+		return -err;
 	}
 
 	/* recv total_bytes */
@@ -738,16 +916,57 @@ int send_recv_data(int lfd, int fd, uint32_t total_bytes)
 			err = bytes > total_bytes ? -E2BIG : -EINTR;
 	}
 
+	if (sync_initialized) {
+		int sync_err;
+
+		sync_err = pthread_mutex_lock(&arg.recv_mutex);
+		if (!sync_err) {
+			arg.recv_err = err;
+			arg.recv_done = true;
+			pthread_cond_signal(&arg.recv_cond);
+			pthread_mutex_unlock(&arg.recv_mutex);
+		} else if (!err) {
+			err = -sync_err;
+		}
+	}
+
 	WRITE_ONCE(arg.stop, 1);
-	pthread_join(srv_thread, &thread_ret);
-	if (IS_ERR(thread_ret)) {
-		log_err("Failed in thread_ret %ld", PTR_ERR(thread_ret));
-		err = err ? : PTR_ERR(thread_ret);
+	{
+		int join_err;
+
+		join_err = pthread_join(srv_thread, &thread_ret);
+		if (join_err) {
+			log_err("Failed to join server thread: %d", join_err);
+			err = err ? : -join_err;
+		} else if (IS_ERR(thread_ret)) {
+			log_err("Failed in thread_ret %ld", PTR_ERR(thread_ret));
+			err = err ? : PTR_ERR(thread_ret);
+		}
+	}
+
+	if (sync_initialized) {
+		pthread_cond_destroy(&arg.recv_cond);
+		pthread_mutex_destroy(&arg.recv_mutex);
 	}
 
 	return err;
 }
 
+int send_recv_data(int lfd, int fd, uint32_t total_bytes)
+{
+	return __send_recv_data(lfd, fd, total_bytes, NULL);
+}
+
+int send_recv_data_with_mptcp_stats(int lfd, int fd, uint32_t total_bytes,
+				    struct mptcp_test_stats *stats)
+{
+	if (!stats)
+		return -EINVAL;
+
+	memset(stats, 0, sizeof(*stats));
+	return __send_recv_data(lfd, fd, total_bytes, stats);
+}
+
 int tc_prog_attach(const char *dev, int ingress_fd, int egress_fd)
 {
 	int ifindex, ret;
diff --git a/tools/testing/selftests/bpf/network_helpers.h b/tools/testing/selftests/bpf/network_helpers.h
index c7a1fd119e377..8f23528672e1c 100644
--- a/tools/testing/selftests/bpf/network_helpers.h
+++ b/tools/testing/selftests/bpf/network_helpers.h
@@ -102,6 +102,22 @@ struct nstoken;
 struct nstoken *open_netns(const char *name);
 void close_netns(struct nstoken *token);
 int send_recv_data(int lfd, int fd, uint32_t total_bytes);
+
+#define MAX_MPTCP_TEST_SUBFLOWS 8
+
+struct mptcp_subflow_test_stats {
+	struct sockaddr_storage local_addr;
+	struct sockaddr_storage remote_addr;
+	__u64 bytes_sent;
+};
+
+struct mptcp_test_stats {
+	__u32 num_subflows;
+	struct mptcp_subflow_test_stats subflows[MAX_MPTCP_TEST_SUBFLOWS];
+};
+
+int send_recv_data_with_mptcp_stats(int lfd, int fd, uint32_t total_bytes,
+				    struct mptcp_test_stats *stats);
 int make_netns(const char *name);
 int remove_netns(const char *name);
 
diff --git a/tools/testing/selftests/bpf/prog_tests/mptcp.c b/tools/testing/selftests/bpf/prog_tests/mptcp.c
index d77c9f8c53c75..2e102228c5159 100644
--- a/tools/testing/selftests/bpf/prog_tests/mptcp.c
+++ b/tools/testing/selftests/bpf/prog_tests/mptcp.c
@@ -3,6 +3,7 @@
 /* Copyright (c) 2022, SUSE. */
 
 #include <linux/const.h>
+#include <arpa/inet.h>
 #include <netinet/in.h>
 #include <test_progs.h>
 #include <unistd.h>
@@ -18,6 +19,7 @@
 #include "mptcp_bpf_rr.skel.h"
 #include "mptcp_bpf_red.skel.h"
 #include "mptcp_bpf_burst.skel.h"
+#include "mptcp_bpf_avoid.skel.h"
 
 #define NS_TEST "mptcp_ns"
 #define ADDR_1	"10.0.1.1"
@@ -55,7 +57,6 @@
 #define MPTCP_SCHED_NAME_MAX	16
 
 static const unsigned int total_bytes = 10 * 1024 * 1024;
-static int duration;
 
 struct __mptcp_info {
 	__u8	mptcpi_subflows;
@@ -648,20 +649,37 @@ static int sched_init(char *flags, char *sched)
 	return -1;
 }
 
-static int ss_search(char *src, char *dst, char *port, char *keyword)
+static bool has_bytes_sent_on_path(const struct mptcp_test_stats *stats,
+				   const char *src, const char *dst)
 {
-	return SYS_NOFAIL("ip netns exec %s ss -enita src %s dst %s %s %d | grep -q '%s'",
-			  NS_TEST, src, dst, port, PORT_1, keyword);
-}
+	struct in_addr expected_src, expected_dst;
+	unsigned int i;
+
+	if (inet_pton(AF_INET, src, &expected_src) != 1 ||
+	    inet_pton(AF_INET, dst, &expected_dst) != 1)
+		return false;
+
+	for (i = 0; i < stats->num_subflows; i++) {
+		const struct sockaddr_in *sin_local =
+			(const struct sockaddr_in *)&stats->subflows[i].local_addr;
+		const struct sockaddr_in *sin_remote =
+			(const struct sockaddr_in *)&stats->subflows[i].remote_addr;
+
+		if (sin_local->sin_family == AF_INET &&
+		    sin_remote->sin_family == AF_INET &&
+		    sin_local->sin_addr.s_addr == expected_src.s_addr &&
+		    sin_remote->sin_addr.s_addr == expected_dst.s_addr &&
+		    stats->subflows[i].bytes_sent > 0)
+			return true;
+	}
 
-static int has_bytes_sent(char *dst)
-{
-	return ss_search(ADDR_1, dst, "sport", "bytes_sent:");
+	return false;
 }
 
 static void send_data_and_verify(char *sched, bool addr1, bool addr2)
 {
 	struct timespec start, end;
+	struct mptcp_test_stats stats = {};
 	int server_fd, client_fd;
 	unsigned int delta_ms;
 
@@ -676,8 +694,9 @@ static void send_data_and_verify(char *sched, bool addr1, bool addr2)
 	if (clock_gettime(CLOCK_MONOTONIC, &start) < 0)
 		goto fail;
 
-	if (!ASSERT_OK(send_recv_data(server_fd, client_fd, total_bytes),
-		       "send_recv_data"))
+	if (!ASSERT_OK(send_recv_data_with_mptcp_stats(server_fd, client_fd,
+						       total_bytes, &stats),
+		       "send_recv_data_with_mptcp_stats"))
 		goto fail;
 
 	if (clock_gettime(CLOCK_MONOTONIC, &end) < 0)
@@ -686,14 +705,30 @@ static void send_data_and_verify(char *sched, bool addr1, bool addr2)
 	delta_ms = (end.tv_sec - start.tv_sec) * 1000 + (end.tv_nsec - start.tv_nsec) / 1000000;
 	printf("%s: %u ms\n", sched, delta_ms);
 
+	if (!ASSERT_GE(stats.num_subflows, 2, "two subflows established")) {
+		close(client_fd);
+		goto fail;
+	}
+
+	if (!ASSERT_LE(stats.num_subflows, MAX_MPTCP_TEST_SUBFLOWS,
+		       "subflow count within stats capacity")) {
+		close(client_fd);
+		goto fail;
+	}
+
 	if (addr1)
-		CHECK(has_bytes_sent(ADDR_1), sched, "should have bytes_sent on addr1\n");
+		ASSERT_TRUE(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_1),
+			    sched);
 	else
-		CHECK(!has_bytes_sent(ADDR_1), sched, "shouldn't have bytes_sent on addr1\n");
+		ASSERT_FALSE(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_1),
+			     sched);
+
 	if (addr2)
-		CHECK(has_bytes_sent(ADDR_2), sched, "should have bytes_sent on addr2\n");
+		ASSERT_TRUE(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_2),
+			    sched);
 	else
-		CHECK(!has_bytes_sent(ADDR_2), sched, "shouldn't have bytes_sent on addr2\n");
+		ASSERT_FALSE(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_2),
+			     sched);
 
 	close(client_fd);
 fail:
@@ -820,6 +855,18 @@ static void test_burst(void)
 	mptcp_bpf_burst__destroy(skel);
 }
 
+static void test_avoid(void)
+{
+	struct mptcp_bpf_avoid *skel;
+
+	skel = mptcp_bpf_avoid__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load: avoid"))
+		return;
+
+	test_bpf_sched(skel->maps.avoid, "avoid", WITH_DATA, WITHOUT_DATA);
+	mptcp_bpf_avoid__destroy(skel);
+}
+
 void test_mptcp(void)
 {
 	if (test__start_subtest("base"))
@@ -842,4 +889,6 @@ void test_mptcp(void)
 		test_red();
 	if (test__start_subtest("burst"))
 		test_burst();
+	if (test__start_subtest("avoid"))
+		test_avoid();
 }
diff --git a/tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c b/tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c
new file mode 100644
index 0000000000000..50780a7ddeccc
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026, MPTCP. */
+
+#include "mptcp_bpf.h"
+#include <bpf/bpf_tracing.h>
+
+extern bool mptcp_subflow_active(struct mptcp_subflow_context *subflow) __ksym;
+extern void mptcp_subflow_set_avoid(struct mptcp_subflow_context *subflow,
+				    bool avoid) __ksym;
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops")
+int BPF_PROG(bpf_avoid_get_send, struct mptcp_sock *msk)
+{
+	struct mptcp_subflow_context *subflow;
+	bool scheduled = false;
+
+	bpf_for_each(mptcp_subflow, subflow, (struct sock *)msk) {
+		/*
+		 * ADDR_2 is the peer's additional endpoint (ID 1).
+		 * Avoid it independently of iterator ordering.
+		 */
+		if (subflow->remote_id == 1)
+			mptcp_subflow_set_avoid(subflow, true);
+
+		if (mptcp_subflow_active(subflow) && !subflow->avoid) {
+			mptcp_subflow_set_scheduled(subflow, true);
+			scheduled = true;
+		}
+	}
+
+	return scheduled ? 0 : -1;
+}
+
+SEC(".struct_ops.link")
+struct mptcp_sched_ops avoid = {
+	.get_send	= (void *)bpf_avoid_get_send,
+	.name		= "bpf_avoid",
+};
-- 
2.43.0

