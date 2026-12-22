Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927741;
	b=fZWfnM9aiFXY/MlTnLgFIVGZ1YpOPD9k75CUyep4meph3VmX/6Y8823zT8573Xh/UfER
	 7RYufW5VBsx0Ytv0SiL293xnaiCZn2a5zeR2H8CJ2c/bMJaiE5pc+1MB1pk5b5syYHish
	 kTPcJPPyrbn/BDaxoiaawjYzhonaFxSqpLt1/dWXVTTtAap2F73Av/wu9BH+y/o0NA5vh
	 YLQP4ttkF+mP0EFblUx82B7y5EtArRdQJac1Gl/nTLgT5bZVLnwM6VKLhSXGrjsBNLZqr
	 p5/tSsFDrXStW6ZWjEs1u5WV/zzNDkNknjThz5t5pr3ct945O63OetKAHhhRTyxIELQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927741;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 From:To:Cc:References:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZVO8D4kUN8/+stfavxC8ml7U+awpmXRjUWkysc55Wuc=;
	b=KCdRUEqfIQSV5O6y32mt+hMaRHsGDypt2qAS+ffHFOJ3C4QT5AdxUW4q74ClrrN6S3m3
	 DSe2TPx/6dF6Ez/avpcwfhkPqY2sxwHz3ubQ05m0fRuE8eM3rp139BT5ruu83s6sOwwmo
	 4ZWqZXFRcchSMdnGV4P0WMoJ0EDXZJXJO14jI083kXzIDjuTPbwRXSEfPwy5IhjDJJ/Za
	 p16/oAO2+/Nl1KKBRa4Knh4KthNC/v7a/YkYQK3bIER9RBfTKlvr9a+pYqUpHCOlwT4KO
	 RFPreKXKZ8R9nCSA3lzfhmtnyURXV9Q745oCVFslnFlW8bJHf58T7kgYU6wgigjqucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GdWMLL47;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403F1606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 08:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403F1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GdWMLL47
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797927740;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZVO8D4kUN8/+stfavxC8ml7U+awpmXRjUWkysc55Wuc=;
	b=GdWMLL47tUoGQvX/lrftnlHw1RtdbwfCLuVanKu657GKh/LLNJpfYhWUb/GEWxC/qjqnWH
	iuPJ2brGl3ftcsGP/vuCuktVUh4PTmytHSz8bafhtl+C/0L8etzkJHvJiwyTMUvIZBqoyN
	V1XipZ4KBhrTG+QNLkNZvuAAz71s0Ug=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-482-zD9iEUxCMIm8RgupYmN71w-1; Tue, 22 Dec 2026 08:22:16 +0000
X-MC-Unique: zD9iEUxCMIm8RgupYmN71w-1
X-Mimecast-MFC-AGG-ID: zD9iEUxCMIm8RgupYmN71w_1797927736
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bdb698fa3dso4127595e9.3
        for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 00:22:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927735; x=1798532535;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVO8D4kUN8/+stfavxC8ml7U+awpmXRjUWkysc55Wuc=;
        b=YJdn3D6v+9QKQRVF0Q+2vk+ggCCW2zKl7z0GIgxVylcsV20MXWoTtANb800Ez7b+xE
         FvH2+O5S+lmIhmH4jnksKBRZ3rzgeApSeXmEUzqjbqZEulnZm0hFQ1qBW9vhQgtVGKbz
         IDnYl9WRQTe81GoESLrSWn7aeC//GDMy/3sh+at+dwMMlLp6liOqyNGbK9LR/3SD3IG5
         +wmVrSpqhn3IJgYyIvaItERVf2YPRTkdx7Fy85beTQ/F8a68V4blp/bmkyWn+GCb9wwN
         pAUKlmFDnMke/u/n8qrYaV7JETxzfEmO8RIBbFn2ubIKSB7zcD9jjP76oLeXG85q1ei3
         sG4A==
X-Forwarded-Encrypted: i=1; AL+hErF3KJ90wMzJvZfavJdIRyGT/gI4SIOXFsoO6J7poBZE6t8gcNlfzptGk4w+Pxe+KO0T5YjSVA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEJGRgUeyygHh4odr1kZIiafLi8Y+sES6dfH3RYTif+o5SfgTqO
	i8P6Dg5xbh3Rd9shyVxiMDw5uPQAykT6Sm4qUyeid4NeCc3Qlj3c6DMXzJJAAm+zKqm8fAaHtcD
	ta7pmCSmFSewj32oNOruWI7yhk5X+5K0SOUNm/OdhELESfTDEoFkBIddt
X-Gm-Gg: AZFdTZfuBQ4e6vUND1TN490tm4L6MYdDH5r6yR2Z6KEIzsGUZL1uGvV5k8tuQ0mXI72
	McOlYd1RquuHTi9ap6SkCtIDqkxm4cQsLASbsAjIJJMOnydW62TmYK7vwRtO4hCYvKf17vUquoJ
	34l3eN9IhJ4kg8FShsYtxZua0ZkpPFjNbOfKRvf2ewj6vj/ohF0qW/GJ5d7YQmWNRndsxJEVk/i
	gt+U3eqXdDlMZjqNbYKoiNZlQbvjV5abSXeUGpkz77oJemEa95tkgvGoqTwPVIfeLXcI8I5Kfz/
	4tXENiiWA2YIeMTsE80eo5V8ql/Y57DWDYNt/Aar+VivGCRRgXgp6oj9HH8ok8+ttGmBwTHSJuk
	+BmPJa92qRwXNGiRYu4k3PA5AKuLj0OOgqNsXSZGlpx2jLtpFvqAfSOgui3jIXq436qjKfEb7DZ
	zw22TUcp5l3UQanLUxkCfkL9DmI6IBYo1s8Z6VxVWIuVG/pc1vnWHuJdE=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bdcf8911b6mr22159595e9.10.1797927735600;
        Tue, 22 Dec 2026 00:22:15 -0800 (PST)
X-Received: by 2002:a05:600c:3e0b:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bdcf8911b6mr22159145e9.10.1797927735179;
        Tue, 22 Dec 2026 00:22:15 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm173641335e9.5.2026.12.22.00.22.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 00:22:14 -0800 (PST)
Message-ID: <7d02013c-ba0f-453b-aa77-58d716924716@redhat.com>
Date: Tue, 22 Dec 2026 09:22:13 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] mptcp: diag: fix use-after-free in subflow_get_info()
From: Paolo Abeni <pabeni@redhat.com>
To: whipsee@icloud.com, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, horms@kernel.org
References: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
 <342ed668-783d-4697-bb35-50611a5a2648@redhat.com>
In-Reply-To: <342ed668-783d-4697-bb35-50611a5a2648@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8CpVgzeqwfJ89e93oTyAj4x3kTZE31hyC_pJ7qDZI7w_1797927736
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/22/26 09:20, Paolo Abeni wrote:
> On 12/21/26 20:51, whipsee@icloud.com wrote:
>> tcp_diag_dump() collects the sockets of an ehash bucket under the bucket
>> lock, takes a reference on each of them, drops the lock and fills the
>> netlink reply afterwards. For a subflow, tcp_diag_get_aux() reads
>> icsk_ulp_ops and then calls subflow_get_info().
>>
>> subflow_get_info() takes the subflow socket lock first and enters the
>> RCU read side only after that. If the subflow is closed in between,
>> tcp_cleanup_ulp() runs subflow_ulp_release() under the socket lock. That
>> queues the context for freeing, but leaves icsk_ulp_data pointing to it.
>> tcp_cleanup_ulp() then clears only icsk_ulp_ops.
>>
>> When the reader waited for the socket lock, or was delayed before it,
>> the grace period can end before the reader calls rcu_read_lock(). The
>> read side does not protect the context in that case, because the free
>> was queued before it started. The reader loads the stale icsk_ulp_data
>> and reads freed memory, which is then returned to user space in the
>> netlink reply.
>>
>> Check icsk_ulp_ops again once the lock is held and the RCU read side is
>> entered. A cleared pointer means the ULP was already released, so report
>> no subflow info, as is done when the context pointer is NULL.
>>
>> The window is narrow. To reproduce it reliably, add mdelay(1) before
>> lock_sock_fast() in subflow_get_info() and dump MPTCP subflows with
>> sock_diag while short-lived MPTCP connections are created and closed.
>> KASAN then reports, on a kernel with that delay (line numbers include
>> the added delay):
>>
>>   BUG: KASAN: slab-use-after-free in subflow_get_info (net/mptcp/diag.c:40)
>>   Read of size 1 at addr ffff888003aa6864 by task poc/38
>>
>>   Call Trace:
>>    <TASK>
>>    subflow_get_info (net/mptcp/diag.c:40)
>>    tcp_diag_get_aux (net/ipv4/tcp_diag.c:103 net/ipv4/tcp_diag.c:138)
>>    inet_sk_diag_fill (net/ipv4/inet_diag.c:333)
>>    sk_diag_fill (net/ipv4/tcp_diag.c:284)
>>    tcp_diag_dump (net/ipv4/tcp_diag.c:538)
>>    __inet_diag_dump (net/ipv4/inet_diag.c:823)
>>    netlink_dump (net/netlink/af_netlink.c:2366)
>>    __netlink_dump_start (net/netlink/af_netlink.c:2481)
>>    inet_diag_handler_cmd (net/ipv4/inet_diag.c:983)
>>    netlink_rcv_skb (net/netlink/af_netlink.c:2591)
>>    netlink_unicast (net/netlink/af_netlink.c:1342)
>>    netlink_sendmsg (net/netlink/af_netlink.c:1927)
>>    __sys_sendto (net/socket.c:816)
>>
>>   Allocated by task 46:
>>    subflow_create_ctx (net/mptcp/subflow.c:1938)
>>    subflow_ulp_init (net/mptcp/subflow.c:2077)
>>    tcp_set_ulp (net/ipv4/tcp_ulp.c:150)
>>    mptcp_subflow_create_socket (net/mptcp/subflow.c:1899)
>>
>>   Freed by task 12:
>>    kvfree_rcu_cb (mm/slub.c:6897)
>>    rcu_core (kernel/rcu/tree.c:2919)
>>    handle_softirqs (kernel/softirq.c:669)
>>
>>   Last potentially related work creation:
>>    call_rcu (kernel/rcu/tree.c:3395)
>>    mptcp_subflow_free_ctx (net/mptcp/protocol.h:819)
>>    tcp_cleanup_ulp (net/ipv4/tcp_ulp.c:124)
>>    tcp_v4_destroy_sock (net/ipv4/tcp_ipv4.c:2491)
>>    inet_csk_destroy_sock (net/ipv4/inet_connection_sock.c:1305)
>>    __tcp_close (net/ipv4/tcp.c:3319)
>>    __mptcp_close_ssk (net/mptcp/protocol.c:2764)
>>
>> Fixes: b8adb69a7d29 ("mptcp: fix lockless access in subflow ULP diag")
>> Assisted-by: Claude:claude-sonnet-5-5
>> Signed-off-by: Mihalis Haatainen <mihalis.haatainen@bountyy.fi>
> 
> You sent the same patch 3 times in a few mins, every time with a different
> formal error. Please read carefully the process documentation, experiment
> locally till you are sure to get it right, and wait at least 48h more
> before re-submitting.
I almost forgot: this should go via the mptcp tree and the mptcp ML.

/P
