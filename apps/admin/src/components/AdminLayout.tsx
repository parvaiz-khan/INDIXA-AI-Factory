import React from 'react';
import { Layout, Menu } from 'antd';
import Link from 'next/link';

const { Header, Content, Sider } = Layout;

export default function AdminLayout({ children }: { children: React.ReactNode }) {
  return (
    <Layout style={{ minHeight: '100vh' }}>
      <Sider>
        <div style={{ color: 'white', padding: 16, fontWeight: 'bold' }}>INDIXA</div>
        <Menu theme="dark" mode="inline" defaultSelectedKeys={["1"]}>
          <Menu.Item key="1"><Link href="/">Dashboard</Link></Menu.Item>
          <Menu.Item key="2"><Link href="/users">Users</Link></Menu.Item>
          <Menu.Item key="3"><Link href="/partners">Partners</Link></Menu.Item>
          <Menu.Item key="4"><Link href="/orders">Orders</Link></Menu.Item>
          <Menu.Item key="5"><Link href="/payments">Payments</Link></Menu.Item>
        </Menu>
      </Sider>
      <Layout>
        <Header style={{ background: '#fff', padding: 0 }} />
        <Content style={{ margin: '16px' }}>{children}</Content>
      </Layout>
    </Layout>
  );
}
